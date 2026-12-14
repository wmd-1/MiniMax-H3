# HANDOFF：分镜剧本 Markdown → Ref2VA 分段生成脚本的标准做法

> 适用对象：拿到一份「分镜剧本 / 分段提示词 md」，需要产出 `scripts/prompts/<场景>/segN.txt` + 若干 `ref2va-*-sglang.sh` 批量脚本的 agent。
> 本方法已在 13 个分段版本上反复验证（共 203 个分段提示词、32 个批量脚本）：交薪通 v1~v4、对公风控 A/B、风控定稿版三区间、营销情报官、银行卡限额四服务、信用卡逾期、惠民贷四服务、工会活动回顾三版（不含更早已存在的 story 4 段）。
> 文中数字、端口、镜像、用例编号均为当前仓库实测值；标「运行待验」的是**没能在真实推理服务上验证**的部分，接手后需补测。
> 相关：超时机制与镜像切版见 `HANDOFF-generation-timeout-3h.md`；部署变体见 `HANDOFF-4-variants.md`。

---

## 1. 产出物与命名约定

| 产物 | 位置 | 要点 |
|---|---|---|
| 分段提示词 | `scripts/prompts/<场景>/segN.txt` | 与源 md 围栏块**逐字一致**；LF；尾部空行裁剪 |
| 批量脚本 | `scripts/ref2va-<场景>-<字母>-sglang.sh`；版本多时用子目录 `scripts/gjb/`、`scripts/gjb2/`、`scripts/gjb3/` | 每份脚本内置**全量段映射表**，默认只跑自己那段区间 |
| 冒烟用例 | `tests/run-batch-script-tests.sh` 追加 `T<NN>` | 新场景至少一组：请求数 / 逐段时长 / 图序 / 映射表一致 / 默认前缀 |

脚本骨架（各场景同构）：

```bash
seg_out()   # 输出名 = OUTPUT_PREFIX + 段提示词文件名 stem：seg3.txt -> <前缀>seg3.mp4
seg_idx()   # 从 stem 取段号（10#$num，兼容 p01 / seg01 补零写法）
seg_imgs()  # 段号查 SEG_IMG_BY_IDX；显式覆盖时按「位置」对应
seg_dur()   # DURATION 全局 > SEGMENT_DURATIONS_STR 逐段 > 段号查表 > DEFAULT_DURATION
```

**为什么按段号查表而不是按循环序号**：批量脚本最常见的事故是「只重跑失败的 seg8、seg9」——用序号索引会把别的段的图和时长配上去。stem 命名 + 段号查表使任意子集重跑都不错位、不覆盖。所以**拆分出的每个脚本都保留完整映射表**，彼此之间只改 `for i in ...` 段号列表、`PORT`、区间说明文字。

---

## 2. 七步流程（顺序不要跳）

### ① 先摸清源文档结构

```bash
MD="scripts/<剧本>.md"
wc -l < "$MD"; file "$MD" | sed 's/.*: //'        # 是否 CRLF
grep -c '^### Segment\|^### Seg \|^### P' "$MD"    # 段标题写法与数量
grep -c '^```text$' "$MD"; grep -c '^```$' "$MD"   # 围栏开/闭，是否等于段标题数
grep -n '参考图\|上传顺序\|素材' "$MD" | head        # 图片映射写在哪、什么分隔符
```

踩过的三个坑：

- **CRLF**：`file` 报 `with CRLF line terminators` 时，`^```text$` 匹配不到（行尾还有 `\r`），抽取会**静默产出 0 个文件**。做法：逐行 `sub(/\r$/,"",l)` 再匹配，输出统一 LF。
- **段号偏移**：`### Segment 01` 的编号从第 13 个字符起，`### Seg 01` 从第 9 个起，`### P01` 从第 6 个起。取错位置 → 段号算成 0 → 一个文件都不生成且不报错。
- **段数与围栏数不等**：说明剧本缺段（信用卡逾期版曾缺 4/8/13 段）。**先问清是有意删除还是漏写**，别自己补写剧情。有的剧本干脆没有 ```text 围栏（银行卡限额版），要从 `subject_definitions:` 到 `---` 之间取。

### ② 按「段标题里的段号」命名抽取

文件名段号**必须取自段标题**，绝不能用抽取顺序 —— 缺段时全体错位。不补零（`seg1.txt`）与补零（`seg01.txt`/`p01.txt`）仓库里都有在用，新场景任选其一，但要与该场景脚本的 `for i in ...` 拼名逻辑一致。

### ③ 三重校验（全绿才继续）

| 检查项 | 判据 | 不一致怎么处理 |
|---|---|---|
| 段内 Subject 编号 | `^<Subject N> is` 条数 == 最大 N | 剧本自洽则照抄；不自洽先问，**不要自己重编号** |
| 图数 == Subject 数 | 最大 N == 该段上传人物图数 | 有「无图角色」占编号位 → 改无编号文字称呼（风控 seg8/9、定稿版 seg12 处理过） |
| defs ↔ 上传序 | 第 k 张上传图 == `<Subject k>` 的图 | **以 `subject_definitions` 为权威**，改文档里的「素材/参考图」映射行去对齐它 |
| `<Picture M>` 最大号 | == 该段照片张数（gjb 版人物与照片统一编号） | 注意 `Picture 2 ～ 7 = 1-4-1.jpg ～ 1-4-6.jpg` 这类**区间简写必须展开**，否则漏图 |
| 台词标签 | 每个 `<d>` 都有显式 `(Sx)` | 缺失就补，md 与 prompt 同改（营销版补 2 处、银行卡版补 13 处）；齐声句写 `(S1,S2)` 属已标注，别当漏标改 |
| 时长 | 段标题行 / 总览表 / 正文描述三处一致，累加 == 文档声明总时长 | 任一不同就问哪个权威，别默认表对 |

校验脚本本身也要防呆 —— 我犯过并被测试救回来的四类：

1. `grep -c '^<Subject [0-9]+> is'` 在 BRE 下把 `+` 当字面量 → 恒为 0，误报「编号不连续」；写成 `[0-9][0-9]*`。
2. `sed 's/[^0-9]//g'` 处理 `15.0s` 得 `150` → 时长虚高 10 倍；先 `gsub(/[^0-9.]/)` 再 `sub(/\.0$/)`。
3. `tr '→' '\n'` 在多字节文本上按**字节**替换，`→` 的字节会命中汉字内部字节，把「主视觉」之类切碎丢行；分隔请用 `awk`/`sed` 而不是 `tr`。
4. 比对 md 块与 prompt 时，两边要做**同样**的尾部空行裁剪，否则每段都假阳性 1 行差异。

### ④ 确认决策项，再写脚本

需要问清（或用默认并显式写明）的五件事：

- **拆几个脚本 / 怎么切段**：优先按总时长均衡（工会版 8/8/11 = 104/88/99s），其次按幕次边界；每个脚本都留全量表。
- **端口**：见 §3 分配表现状。多场景共用 30010-30013 时，必须在脚本头部注明「同时只跑一个场景，否则争用」。
- **`IMAGE_PREFIX`**：新场景分配**独立子目录**（理由见 §4）。
- **`ASPECT_RATIO`**：剧本多数没写比例，默认 16:9；同一场景的多个脚本必须一致，否则产物无法 concat。
- **参数例外**：如果某场景要改 `STEPS`/`MODEL`，在脚本头部显著标注（工会版 `STEPS=6`、`MODEL=Pika-Labs/Pika-H3-Flex`，其余场景 50 / `MiniMaxAI/MiniMax-H3`）。

### ⑤ 写第一个脚本，其余从它派生

第一个脚本用 Write 完整写出（含头部说明块）；后续脚本用 `cp` + 定点 `sed` 派生，**不要**手抄重写，否则表会漂移。派生后立刻核：

```bash
# 表逐字一致（三条断言，测试里也有）
for x in b c d; do diff <(sed -n '/SEG_IMG_BY_IDX=/,/^)$/p' ref2va-a-sglang.sh) \
  <(sed -n '/SEG_IMG_BY_IDX=/,/^)$/p' ref2va-$x-sglang.sh) && echo "$x OK"; done
```

派生脚本的三个强制动作：

1. **`chmod +x`**（工具新建的脚本常是 644，会带进 git 记录权限位）；
2. `bash -n` 语法检查；
3. 检查文档行是否跟着代码变了 —— 用户手改端口后，头部的 `【A：… → :30010】`、用法示例、`PORT(30010)` 说明会残留旧值（实际发生过），要一并同步。

批量 `sed 's|gjb2|gjb3|g'` 这类**全文替换会吃掉兄弟版本的说明行**（把「gjb2 -> scripts/gjb2/…」也改了），替换后要重写版本对照块并检查 `grep -n 'gjb2'` 的每处残留是否都是有意保留。

### ⑥ 加冒烟用例并在容器实测

见 §5。要求：逐段断言请求数、`target.duration_seconds` 序列、`conditions` 数量与**文件名顺序**、跨脚本合计时长、映射表一致性、默认 `IMAGE_PREFIX`/`MODEL`/`STEPS`。

### ⑦ 交付报告

- 必须给**实测输出**（套件通过数、并行跑的段数/时长/产出数），不接受纯静态核对；
- 没在真实服务上验过的项显式标「运行待验」（如：中文文件名能否被迁移服务器接受、小数时长的 `seconds` 取整是否影响出片、图片宽高比）；
- 声称的改动范围要与 `git status` 一致。

---

## 3. 现状盘点（新增场景时对照，别撞名撞端口）

| 场景 | 段数 | 总时长 | 脚本 | 端口 | `IMAGE_PREFIX` | `ASPECT_RATIO` |
|---|---|---|---|---|---|---|
| 交薪通 v1 | 8 | 120s（统一 15s/段） | `ref2va-jiaoxintong-sglang.sh` | 30010 | `images/` | **9:16** |
| 交薪通 v2 | 9 | 逐段取值 | `ref2va-jiaoxintong2-sglang.sh` | 30010 | `images/` | **9:16** |
| 交薪通 v3 / v4 | 7 / 7 | 逐段取值 | `ref2va-jiaoxintong3/4-sglang.sh` | 30010 | `images/` | 16:9 |
| 对公风控研判官 | 12 | 175s | `ref2va-fengkong-a/b` | 30010/11 | `images/` | 16:9 |
| 风控定稿版 | 16 | 205s | `ref2va-fengkong2-a/b/c` | 30010/11/12 | `images/` | 16:9 |
| 对公营销情报官 | 14 | 210s | `ref2va-yingxiao-a/b` | 30010/11 | `images/` | 16:9 |
| 银行卡限额与管控 | 15 | 188s | `ref2va-yinhang-a/b/c/d` | 30010-30013 | `images/yhk/` | 16:9 |
| 信用卡逾期还款纠纷 | 14 | 204s | `ref2va-xyk-a/b` | **30012/30013** | `images/xyk/` | 16:9 |
| 惠民贷风波 | 15 | 225s | `ref2va-hmd-a/b/c/d` | 30010-30013 | `images/hmd/` | 16:9 |
| 工会活动回顾（32 段版） | 32 | 297.5s | `scripts/gjb/ref2va-a/b/c` | 30010-30012 | `images/gjb/` | 16:9 |
| 工会活动回顾（27 段去字幕版） | 27 | 291s | `scripts/gjb2/ref2va-a/b/c` | 30010-30012 | `images/gjb/` | 16:9 |
| 工会活动回顾（12-03 修订版） | 27 | 291s | `scripts/gjb3/ref2va-a/b/c` | 30010-30012 | `images/gjb/` | 16:9 |

输出前缀一律 `<场景>_`：`hmd_seg8.mp4`、`xyk_seg14.mp4`、`gjb_p07.mp4`、`gjb2_seg03.mp4`、`gjb3_seg03.mp4` —— 同一场景的多版/多拆分天然不覆盖。

除 `gjb*` 三版外，全部脚本共用 `MODEL=MiniMaxAI/MiniMax-H3`、`STEPS=50`、`SHORT_EDGE=768`、`SEED=3101`、`FLOW_SHIFT=12.0`、`AUDIO_FLOW_SHIFT=3.0`。

---

## 4. 参考图三条硬约束

1. **独立子目录**。同名文件在不同剧本指代不同人物：`xl.png` 在信用卡/银行卡版是女柜员小刘、在惠民贷版是男催收小刘、在风控版是小李；`xw.png` 在营销版与惠民贷版都是「小王」但不同演员。共用 `images/` 会互相覆盖导致串角色。写法用**无冒号**形式以便置空关闭：`IMAGE_PREFIX="${IMAGE_PREFIX-http://53.192.28.254:8210/images/<场景>/}"`。
2. **文件名必须 ASCII**。剧本里的 `姣姣.jpg`、`陈总.jpg` 之类中文名在 URL 里风险未定（运行待验），已约定改名：`jiaojiao.jpg`、`xiaolu.png`、`main-visual.jpg`、`chen-/song-/li-/du-/liu-/wang-zong.jpg`。改名映射要写进脚本头部，否则上传时对不上。
3. **宽高比必须在 1:4 ~ 4:1**。迁移服务器实测：308×1420（1:4.61）直接 HTTP 400；补白到 408×1420（1:3.48）通过。别贴着 1:3.99 做，留余量。校验失败时报错在轮询阶段才出现，脚本会把返回体打出来 —— 先看返回体再怀疑脚本逻辑。

---

## 5. 测试环境与用例

```bash
# 复用既有容器（不新建/不构建镜像，符合项目测试规则）
docker start h3-test || docker run -d --name h3-test --entrypoint bash \
  -v /home/wmd/projects/MiniMax-H3:/work:ro video-vllm:v0.34.0 -c 'sleep infinity'

docker exec h3-test bash -lc 'bash /work/tests/run-batch-script-tests.sh'   # 退出码 0 为通过
```

- 当前状态：**用例编号到 T31，最近一次全绿 503 项 / 0 失败**。
- `tests/mock_video_server.py` 同时模拟 sglang 异步（`POST /v1/videos` → `GET /v1/videos/{id}` → `/content`）与 vLLM 同步（`/v1/videos/sync`），并把**完整请求体逐行**写入 JSONL 供 `jq` 断言。
- 镜像现状：`docker-compose.yml` 声明 `sglang-video:v0.5.22`、`docker-compose.vllm.yml` 声明 `video-vllm:v0.34.0`；本机只剩后者，故 h3-test 用它重建（自带 jq-1.7）。用 `:latest` 会被当成拉远端镜像并失败。
- 新增用例的四条纪律：
  1. 断言前**必须截断日志**（`: > "$POSTS"`、以及第二/三/四服务的 JSONL），否则上一用例的残留请求会让「请求数」翻倍；
  2. 不要用「第 N 条请求 == 段 N」这种隐含假设，多脚本并行时按服务各自的文件与位置取；
  3. `OUTPUT_PREFIX` 传目录+前缀时别写成 `..._seg`，否则与 stem 拼成 `_segseg1`；
  4. 测试用显式段号列表驱动，不要依赖脚本的默认区间 —— 否则用户改默认值会把测试弄挂。
- `docker exec` 里跑长命令的两个老问题：外层单引号内再套单引号会被截断；`pkill -f <脚本名>` 会命中自身 `bash -lc` 命令行而把会话杀掉（退出码 143）。做法：脚本先写文件再执行，清理与断言分两次 exec。

---

## 6. 请求体与参数要点

```jsonc
{ "model": ..., "prompt": "<整段提示词>", "seconds": 11, "task": "ref2va",
  "conditions": [ {"type":"image","uri":"http://…/1-4-1.jpg","role":"reference"}, … ],
  "target": {"short_edge":768,"aspect_ratio":"16:9","duration_seconds":11.5},
  "num_outputs_per_prompt":1,"num_inference_steps":50,
  "flow_shift":12.0,"audio_flow_shift":3.0,"seed":3101 }
```

- **条件顺序有语义**：SGLang Cookbook §10 明确 `Ref2VA condition order is semantic and must match the one-based material tags in the prompt`。所以 `conditions[]` 必须严格等于该段上传序（人物图在前、照片在后；gjb 版则是 Picture 1..N 统一序）。
- **小数时长**：`target.duration_seconds` 是生效字段（Cookbook §10），且必须落在 **4–15 秒**；顶层 `seconds` 传整数（脚本用 `${dur%%.*}` 向下取整，11.5→11）。真实服务上是否有副作用**运行待验**。
- **韧性逻辑别简化**：服务端约 100 分钟会把 job 标 `failed`（详见 `HANDOFF-generation-timeout-3h.md`）。脚本策略是
  ①`status=failed` 但服务端在线 → **不重提**，继续等落盘（先 `url` 再 `/content` 兜底）；
  ②只有轮询本身失败（job 丢失）才重提，上限 `MAX_RETRIES`；
  ③真实请求错误（如 400 比例不合规）**不靠重试自愈**，打印返回体后放弃该段并继续下一段。
- 本地目录模式：`IMAGE_PREFIX` 指到本地路径时自动转 `file://<绝对路径>`；已是 `http`/`file://`/绝对路径的项原样保留。

---

## 7. 剧本内容上的处置边界

| 情形 | 做法 | 实例 |
|---|---|---|
| 文档映射行与 `subject_definitions` 顺序冲突 | 改**文档**去对齐 defs，脚本只认 defs | 信用卡版总览表 3/9/4 行、惠民贷版「素材」行 7 处 |
| 有角色无参考图却占了 `<Subject N>` | 去掉编号改文字称呼（会与第 N 张上传图撞位） | 风控 seg8/9、定稿版 seg12（小陈提为 Subject 1） |
| 台词缺 `(Sx)` | md 与 prompt **同改**（md 是单一事实源，改完从 md 重抽） | 营销版 2 处、银行卡版 13 处 |
| 齐声句 | `(S1,S2)` 视为已显式标注，**不要**改成单说话人 | 工会版 Seg 01；12-03 版删掉了 Seg25/26 的合读句 |
| 台词里的阿拉伯数字 / `XX` 占位 | 提示 TTS 风险，由剧作者定；不改剧情内容 | 惠民贷段12 `XX`→中文「某」；工会 12-03 版数字中文化 |
| 纯图形定帧卡（无参考图） | 先问：不送模型 / 空 conditions / 改 `t2va`。别默认能送 | 信用卡版段14，最终剧作者改为带 1 张图的 9s 段 |
| 段号跨段递增的全局 `(Sx)` | 属应纠正写法，但**一律以最新 md 为准照抄**，不顺手统一 | 见项目内约定 |

---

## 8. 提交约定

- 信息格式 `type(scope): 中文短标题` + 分条正文（**半角冒号**；写错可用未推送的 `--amend` 只改标题）。
- 一个阶段合并一笔（代码 + prompts + 测试 + 文档），除非需要独立回滚；正文里分条写清「新增了什么 / 改了剧本哪些行 / 校验了什么 / 用例编号与断言数」。
- 提交前必查：`git status --short` 范围、新脚本权限位是否 `100755`、脚本默认区间是否残留「只重跑某几段」的临时改动、临时产物（`.n`、`.bak`、`/tmp` 拷贝）是否留在仓库里。
- 本环境**无 GitHub 推送凭据**：`git add/commit` 可做，`git push` 必须由用户在交互式终端执行，不代为处理凭据。

---

## 9. 接手时的最小验收清单

```
[ ] file 显示无 CRLF（或抽取已去 \r）
[ ] 段标题数 == 围栏开数 == 闭数 == prompts 文件数
[ ] 27/32… 每段：Subject 连续、图数匹配、Picture 号匹配、<d> 全带 (Sx)
[ ] 段标题时长 == 总览表时长；累加 == 文档声明总时长
[ ] 多脚本映射表逐字一致；bash -n 全过；chmod +x 已补
[ ] tests 新增用例并在 h3-test 内全绿（记录通过项数）
[ ] 两/三/四服务真并行跑通：段数分区、合计时长、产出文件数三者对得上
[ ] 头部写清：端口占用冲突、图片子目录与改名映射、宽高比 1:4~4:1、画幅需同步改
[ ] 运行待验项显式列出；git status 与声称范围一致
```
