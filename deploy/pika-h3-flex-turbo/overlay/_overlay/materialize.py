# SPDX-License-Identifier: Apache-2.0
# ---------------------------------------------------------------------------
# 来源：deploy/pika-h3-flex/overlay/_overlay/materialize.py
#       （上游 Niehen6174/Pika-H3-Flex-overlay@2d8d5e4 的离线补丁副本）
#
# 本文件 = 为 Pika-Labs/Pika-H3-Flex-Turbo-LoRA 改写，相对 Pika 版的差异：
#   (1) turbo 仓库是**平铺**的 7 个 safetensors（无 fl2va/ ref2va/ 子目录，
#       也无 per-task manifest.json），所以删掉整套 manifest 校验：
#       rank==128 / alpha==128 / sampling==renoise+knots / sha256 / base pin。
#       那套契约只对 Pika 自带适配器成立，turbo 的 rank 不统一（qkv 768、
#       mlp 256）、BF16、每模块自带 .alpha 标量。
#   (2) 采样契约改由本文件 PROFILES/PARTITIONS 常量给出，经
#       model_index.json 的 _minimax_h3 块交给 sglang 读：
#       dmd_denoising_steps / sigma_shift_scales / stochastic_sampling。
#   (3) base 不再由 adapter manifest pin：走 PIKA_H3_LOCAL_BASE，
#       否则 snapshot_download(TURBO_H3_BASE_REVISION)。
#   (4) 适配器仍是链到 pika/adapter.safetensors（路径是 sglang 侧的契约，
#       名字不能改），内容换成 turbo 文件；Pika 自带 flex 适配器不再加载
#       （turbo 已把 flex 强度 baked 进去：0.5 for 2/4 step、0.6 for 8step_hd）。
#
# ⚠️ 本文件只解决「物化」这一步。以下三件事仍取决于 sglang 侧，
#    跑之前务必按 docker-compose.0.yml 头部注释先 grep：
#    a) turbo 是原生 fused 命名 diffusion_model.blocks.N.attn.qkv_proj、
#       BF16、带 .alpha 标量；Pika 版本走的是 diffusers PEFT
#       transformer_blocks.N.attn.to_{q,k,v} 再映射到 fused。loader 能否直读未验证。
#    b) 4 步能否用 plain euler 取代 Pika 的 renoise（stochastic_sampling）。
#    c) 每模块 .alpha / 不统一 rank 的 scale 计算。
# ---------------------------------------------------------------------------
"""Materialize Pika-Labs/Pika-H3-Flex-Turbo-LoRA into the base-H3 layout.

Turbo LoRA ships flat ``pika_h3_flex_turbo_<steps>[hd]_<task>.safetensors``
files in the **native** fused module layout
(``diffusion_model.blocks.N.attn.qkv_proj`` / ``out_proj`` / ``mlp.fcN``,
plus ``diffusion_model.token_refiner.blocks.N``), so nothing has to be
remapped here: the file is linked verbatim to ``pika/adapter.safetensors``
and sglang's LoRA path does the rest (or rejects it - see the header).

Environment overrides:
  PIKA_H3_LOCAL_BASE      local base H3 root containing FL2VA/ and Ref2VA/
  TURBO_H3_BASE_REVISION  base revision pinned when no local base is given
  TURBO_STEPS             2 | 4 | 8   (default 4)
  TURBO_LITE              1 -> use the rank-32 lite_r32 4-step files
  TURBO_KNOTS             comma list, overrides the schedule of the profile
  TURBO_STOCHASTIC        1 -> keep Pika-style renoise sampling
"""

from __future__ import annotations

import copy
import json
import os
import shutil

UPSTREAM_H3_REPO = "MiniMaxAI/MiniMax-H3"
DEFAULT_BASE_REVISION = "42ed227ee7df40d41602854ae760620d6eb651fe"

COMPONENTS = (
    "text_encoder",
    "tokenizer",
    "processor",
    "video_vae",
    "audio_vae",
    "transformer",
)

# partition dir -> (adapter task, trunk, video shift, tasks)
# video shift 取自 turbo README：FL2VA 6.0、Ref2VA 12.0；音频恒 3.0
PARTITIONS = {
    "FL2VA": {
        "task": "fl2va",
        "trunk": "transformer",
        "video_shift": 6.0,
        "tasks": ["t2va", "fl2va"],
    },
    "Ref2VA": {
        "task": "ref2va",
        "trunk": "transformer_ref",
        "video_shift": 12.0,
        "tasks": ["ref2va"],
    },
}
AUDIO_SHIFT = 3.0
ADAPTER_REL = "pika/adapter.safetensors"

# 步数档位 -> (knots, {task: 文件名})；2 步只发 ref2va（草稿档）
PROFILES = {
    2: (
        (1000, 500),
        {"ref2va": "pika_h3_flex_turbo_2step_draft_ref2va.safetensors"},
    ),
    4: (
        (1000, 750, 500, 250),
        {
            "fl2va": "pika_h3_flex_turbo_4step_fl2va.safetensors",
            "ref2va": "pika_h3_flex_turbo_4step_ref2va.safetensors",
        },
    ),
    8: (
        (1000, 875, 750, 625, 500, 375, 250, 125),
        {
            "fl2va": "pika_h3_flex_turbo_8step_hd_fl2va.safetensors",
            "ref2va": "pika_h3_flex_turbo_8step_hd_ref2va.safetensors",
        },
    ),
}


def _link_or_copy_file(src: str, dst: str) -> None:
    src = os.path.realpath(src)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    if os.path.lexists(dst):
        os.remove(dst)
    try:
        os.link(src, dst)
        return
    except OSError:
        pass
    try:
        os.symlink(src, dst)
        return
    except OSError:
        pass
    shutil.copy2(src, dst)


def _copytree_link_or_copy(src_dir: str, dst_dir: str) -> None:
    for root, _, files in os.walk(src_dir):
        rel_root = os.path.relpath(root, src_dir)
        target_root = dst_dir if rel_root == "." else os.path.join(dst_dir, rel_root)
        os.makedirs(target_root, exist_ok=True)
        for file_name in files:
            _link_or_copy_file(
                os.path.join(root, file_name), os.path.join(target_root, file_name)
            )


def _write_json(path: str, payload: dict) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if os.path.lexists(path):
        os.remove(path)
    with open(path, "w") as f:
        json.dump(payload, f, indent=2)
        f.write("\n")


def _resolve_base_snapshot(revision: str) -> str:
    """Locate the base MiniMax-H3 root that provides FL2VA/ and Ref2VA/."""
    local_base = os.environ.get("PIKA_H3_LOCAL_BASE", "").strip()
    if local_base:
        snapshot = os.path.expanduser(local_base)
        if not os.path.isdir(os.path.join(snapshot, "FL2VA")):
            raise ValueError(
                f"PIKA_H3_LOCAL_BASE={local_base!r} has no FL2VA/ directory"
            )
        return snapshot

    from huggingface_hub import snapshot_download

    return snapshot_download(
        UPSTREAM_H3_REPO,
        revision=revision,
        allow_patterns=[
            f"{partition}/{component}/**"
            for partition in PARTITIONS
            for component in COMPONENTS
        ],
        max_workers=8,
    )


def _link_partition(snapshot: str, partition: str, adapter: str, dst_dir: str) -> None:
    for component in COMPONENTS:
        src = os.path.join(snapshot, partition, component)
        if not os.path.isdir(src):
            raise ValueError(f"{UPSTREAM_H3_REPO} snapshot is missing {src}")
        _copytree_link_or_copy(src, os.path.join(dst_dir, component))
    # The native decoder loads video_vae/source/model.safetensors; the
    # completeness probe only looks at the component root (as for FastH3).
    _link_or_copy_file(
        os.path.join(dst_dir, "video_vae", "source", "model.safetensors"),
        os.path.join(dst_dir, "video_vae", "model.safetensors"),
    )
    _link_or_copy_file(adapter, os.path.join(dst_dir, ADAPTER_REL))


def _profile() -> tuple[tuple[int, ...], dict[str, str]]:
    steps = int(os.environ.get("TURBO_STEPS", "4"))
    if steps not in PROFILES:
        raise ValueError(f"TURBO_STEPS={steps!r} not in {sorted(PROFILES)}")
    knots, files = PROFILES[steps]
    files = dict(files)

    if os.environ.get("TURBO_LITE", "").strip() in {"1", "true", "yes"}:
        if steps != 4:
            raise ValueError("TURBO_LITE=1 is only published for the 4-step profile")
        files = {
            task: name.replace(".safetensors", "_lite_r32.safetensors")
            for task, name in files.items()
        }

    override = os.environ.get("TURBO_KNOTS", "").strip()
    if override:
        knots = tuple(int(part) for part in override.split(",") if part.strip())

    return knots, files


def _model_index(
    template: dict,
    partition: str,
    knots: tuple[int, ...],
    stochastic: bool,
) -> dict:
    spec = PARTITIONS[partition]
    model_index = copy.deepcopy(template)
    release = model_index["_minimax_h3"]
    release["partition"] = spec["task"]
    release["tasks"] = list(spec["tasks"])
    release["dmd_denoising_steps"] = [k for k in knots if k > 0]
    release["sigma_shift_scales"] = {
        "video": spec["video_shift"],
        "audio": AUDIO_SHIFT,
    }
    release["stochastic_sampling"] = stochastic
    release["lora_adapter"] = ADAPTER_REL
    return model_index


def materialize(*, overlay_dir: str, source_dir: str, output_dir: str, manifest: dict) -> None:
    with open(os.path.join(overlay_dir, "model_index.json")) as f:
        template = json.load(f)

    knots, files = _profile()
    if not any(files.get(spec["task"]) for spec in PARTITIONS.values()):
        raise ValueError(f"TURBO_STEPS profile has no adapter files: {files!r}")
    stochastic = os.environ.get("TURBO_STOCHASTIC", "").strip() in {"1", "true", "yes"}
    base_revision = os.environ.get(
        "TURBO_H3_BASE_REVISION", DEFAULT_BASE_REVISION
    ).strip()
    snapshot = _resolve_base_snapshot(base_revision)

    for partition, spec in PARTITIONS.items():
        file_name = files.get(spec["task"])
        if not file_name:
            # 2 步档只发 ref2va 草稿：跳过 FL2VA，实例必须带 --model-variant ref2va
            print(
                f"[turbo-materialize] no {spec['task']} adapter in TURBO_STEPS profile,"
                f" skipping {partition}",
                flush=True,
            )
            continue
        adapter = os.path.join(source_dir, file_name)
        if not os.path.isfile(adapter):
            raise FileNotFoundError(
                f"{adapter} missing; check TURBO_MODEL_DIR mount and TURBO_STEPS"
            )
        targets = [os.path.join(output_dir, partition)]
        if partition == "FL2VA":
            # the root serves t2va/fl2va when no --model-variant is given
            targets.append(output_dir)
        for target in targets:
            _link_partition(snapshot, partition, adapter, target)
            _write_json(
                os.path.join(target, "model_index.json"),
                _model_index(template, partition, knots, stochastic),
            )

    for name in ("LICENSE", "NOTICE"):
        src = os.path.join(source_dir, name)
        if os.path.isfile(src):
            _link_or_copy_file(src, os.path.join(output_dir, name))
