# H3 Ref2VA 分段生成提示词 · 2026 年度个金部/消保部/数经中心工会活动回顾

> 由原分镜脚本（24 场 / 273s）改写为 **32 段、每段 5–15 秒** 的 Ref2VA 生成单元，总时长 **297.5s ≈ 4:57.5**。
> 改写原则：不打乱时序、台词逐字保留、切点尽量落在「。」「！」「；」等句子边界（仅 5 处落在逗号从句处，见文末注 3），语速较原稿放缓至约 **4.5 字/秒**，每段留 1–2 秒呼吸与停留。

---

## 一、使用说明（每段都要遵守）

1. **每个分段是一条独立的生成请求，标签只在各自分段内生效。** 每段都自带完整的六段式结构（`subject_definitions` → `summary` → `retention_analysis` → `detailed_description` → `overall_soundscape` → `non_diegetic_music`），可直接整段粘贴。
2. **上传顺序 = 标签编号顺序。** 每段标题下的「上传顺序」一行即为该段的图片上传次序，`<Subject 1>` 恒为第一位、`<Picture 1>` 恒为该段第一张活动照片。请严格按此顺序上传，映射才不会错位。
3. **形象图只锁一致性，不加任何描述。** `subject_definitions` 里对姣姣 / 小鹿 / 6 位领导只写「身份 + 一切外观以参考图为准」，不写发型、服装、年龄、身材等任何推测性文字。
4. **活动照片一律作为「屏幕内不变形的静态照片」**，只做整幅缓慢推近（100%→106%）与切换，不让模型重绘、不裁切、不增删元素——这是避免人脸被改的关键。
5. **画面内一律不出现文字。** 主题字幕、篇章名、顶部字幕条、底部台词字幕、水印、积分数字，全部后期叠加。所有分段提示词末尾都钉了 "No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame."
6. **口播由模型同步生成，配乐不由模型生成。** `non_diegetic_music` 统一写 `N/A`，BGM 留给剪辑轨道，避免模型自造音乐与 BGM-A/BGM-B 打架。

---

## 二、参考图对照表

| 标签用途 | 文件名 | 说明 |
|---|---|---|
| 主讲解人（上篇·片头·片尾） | `姣姣.jpg` | 左下角固定位 |
| 主讲解人（下篇·片头·片尾） | `小鹿.png` | 下篇固定左下角；双人同框时右下角 |
| 领导寄语 6 位 | `陈总.jpg`、`宋总.jpg`、`李总.jpg`、`杜总.jpg`、`刘总.jpg`、`王总.jpg` | 从左到右排列 |
| 活动照片 | `1-1-1.jpg` … `2-9-6.jpg` | 共 85 张，按分镜表分配（见文末注 2） |
| 片尾主视觉 | 趣味运动会主视觉 | P30 屏幕内主画面 |

---

## 三、分段提示词

### P01 ｜ 片头 A · 双人开场问候 ｜ 8s ｜ T0
**上传顺序**：`姣姣.jpg` → `小鹿.png`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.

summary:
[reference generation] The target video is the opening of a corporate activity-recap film: a clean blue gradient background with drifting light particles fills the frame, then <Subject 1> fades in at the lower-left corner and <Subject 2> at the lower-right corner, both waving and introducing themselves to camera, with the center of the frame kept empty.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity, face, hairstyle and outfit come from 姣姣.jpg; only a fade-in, waving, blinking and lip movement are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identity, face, hairstyle and outfit come from 小鹿.png; only a fade-in, waving, blinking and lip movement are added.

detailed_description:
The target video uses a clean corporate motion-graphics look in a light-blue palette with #1E5EFF accents, soft cinematic lighting, and a calm, welcoming tone. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] The frame opens on an empty blue background, a soft gradient running from pale ice-blue at the edges to a deeper blue at the center, with fine light particles drifting slowly inward and a faint luminous band flowing across the upper third; the middle of the frame stays completely clear. At 00:02.000 <Subject 1> fades in at the lower-left corner from the waist up, occupying about one fifth of the frame width, and <Subject 2> fades in symmetrically at the lower-right corner at the same size. Both face the camera with a friendly smile and raise one hand in a small, natural wave. <Subject 1> (S1) says in a warm, friendly female voice at an easy, unhurried pace, <d>[Chinese] 哈喽，大家好，我是姣姣！</d> She lowers her hand, keeps smiling, and turns her head slightly toward <Subject 2>. <Subject 2> (S2) answers in a bright, lively young female voice at the same relaxed pace, <d>[Chinese] 大家好，我是小鹿！</d> She gives a small wave and settles, both presenters blinking naturally. The camera is locked off with no movement; the particle drift continues to the last frame.

overall_soundscape:
Soft, airy room tone with a faint high shimmer of drifting particles; no other sound events.
non_diegetic_music:
N/A
```

---

### P02 ｜ 片头 B · 开场词收束 ｜ 10s ｜ T0
**上传顺序**：`姣姣.jpg` → `小鹿.png`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.

summary:
[reference generation] A direct continuation of the same blue opening frame: <Subject 1> at the lower-left and <Subject 2> at the lower-right speak one line each and then deliver the closing line together, holding their smiles and waving for the last two seconds with the center of the frame empty.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identical identity and framing to the reference image; only speech, blinking and a small gesture are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identical identity and framing to the reference image; only speech, blinking and a small gesture are added.

detailed_description:
The target video keeps the clean corporate motion-graphics look of the opening, with the same light-blue gradient background, drifting light particles and a clear empty center. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands at the lower-left corner from the waist up, about one fifth of the frame width, and <Subject 2> stands symmetrically at the lower-right corner, both already in place and facing the camera. <Subject 1> (S1) speaks first in a warm, friendly female voice, gesturing once with an open palm toward the empty center, <d>[Chinese] 这一年，工会为大家准备了丰富多彩的活动——</d> she lets the sentence trail off with a small nod. <Subject 2> (S2) picks up immediately in a bright, lively young female voice, and the two then speak the final line in unison with matched timing and energy, <d>[Chinese] 让我们一起重温这段美好时光吧！</d> Both keep their smiles, raise their hands in a light wave and hold that pose through the last two seconds while the particles keep drifting. The camera stays locked off; no zoom, no pan.

overall_soundscape:
Soft airy room tone with a faint particle shimmer continuing underneath both voices.
non_diegetic_music:
N/A
```

---

### P03 ｜ 上篇·第1场 安全知识竞赛 A ｜ 10s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-1-1.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-1-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.

summary:
[reference generation] The first teaching segment of the recap: <Subject 1> stands in the lower-left corner and speaks to camera, while <Picture 1> is shown unchanged inside a centered rounded panel and the background is the same photo blurred and tinted with blue.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity, face, hairstyle and outfit come from 姣姣.jpg; only lip movement, blinking and a slight head tilt are added.
<Picture 1> ([Shot 1] center panel): fully_preserved - the photograph is displayed as-is, with no redrawing, no cropping of people, no deformation and no added elements.

detailed_description:
The target video uses a clean corporate recap layout: a light-blue palette with #1E5EFF accents on #E8F1FF, a soft cinematic finish and a calm, trustworthy tone. The full-frame background is <Picture 1> blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded screen panel holds the sharp version of <Picture 1> with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up, occupying about one fifth of the frame width, body angled slightly toward the center and face to camera. <Picture 1> fills the centered rounded panel as a still image and pushes in very slowly from 100% to 106% across the shot. <Subject 1> (S1) speaks in a warm, friendly female voice at an unhurried pace, <d>[Chinese] 首先，由我带大家回顾行员/派遣员工的九场部门工会活动及总行机关工会系列活动！</d> Her lips and brow follow the speech precisely; she makes one small open-hand gesture toward the panel and gives a light nod on the final clause, then closes her mouth and holds a small smile for the last second. The camera is locked off; the only motion is the panel's slow push-in and the faint blue light drifting across the blurred background.

overall_soundscape:
Quiet indoor room tone throughout, with no other sound events.
non_diegetic_music:
N/A
```

---

### P04 ｜ 上篇·第1场 安全知识竞赛 B ｜ 11.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-1-2.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-1-2.jpg, an activity photograph displayed unaltered inside the centered screen panel.

summary:
[reference generation] The second half of the safety-quiz segment: <Subject 1> reports the quiz name, the participation figure and the coverage rate to camera while <Picture 1> stays clean inside the centered panel.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech-driven facial motion and a small emphasis gesture are added.
<Picture 1> ([Shot 1] center panel): fully_preserved - shown as-is with no deformation and no added elements.

detailed_description:
The target video uses the same clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The full-frame background is <Picture 1> blurred at 30–40 px, scaled to 110% with a 15% blue overlay; the centered rounded panel holds the sharp <Picture 1> with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel and pushes in slowly from 100% to 106%. <Subject 1> (S1) speaks in a warm, friendly female voice, lifting her tone slightly on the event name and landing clearly on the figures, <d>[Chinese] 第一场"安全知识竞赛"，大家线上答题筑牢安全意识，288名小伙伴参与，覆盖率99.3%！</d> She marks the event name with a small raised-hand gesture and gives one confident nod when the numbers arrive, then relaxes into a smile and holds it through the last second. Lip sync is precise and the pace stays unhurried, roughly four to five syllables per second. The camera is locked off with no movement.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P05 ｜ 上篇·第2场 AI 科技知识竞赛 ｜ 11.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-2-1.jpg` → `1-2-2.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-2-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-2-2.jpg, a second activity photograph shown unaltered in the same panel.

summary:
[reference generation] The AI-quiz segment: <Subject 1> reports on camera while the centered panel shows <Picture 1> and then cross-dissolves to <Picture 2>, with the blurred background following each photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one small gesture are added.
<Picture 1> ([Shot 1] center panel): fully_preserved - displayed as-is from the first frame to the dissolve.
<Picture 2> ([Shot 1] center panel after the dissolve): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel, pushing in slowly from 100% to 106%. At 00:05.700 the panel content cross-dissolves softly over 0.5 s from <Picture 1> to <Picture 2> while the presenter, her position, the panel frame and the layout stay completely unchanged, and the blurred background dissolves to match the new photo. <Subject 1> (S1) speaks throughout in a warm, friendly female voice at an unhurried pace, <d>[Chinese] 同期开启的"AI科技知识竞赛"，边答题边学AI新知识，287名小伙伴参与，覆盖率98.9%！</d> She tilts her head slightly on the event name, opens one hand toward the panel on the second clause, and gives a small nod when the coverage figure lands, then smiles and holds through the final second. The camera is locked off; only the panel push-in and the dissolve move.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P06 ｜ 上篇·第3场 文旅推广 A ｜ 12.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-3-1.jpg` → `1-3-2.jpg` → `1-3-3.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-3-1.jpg, an activity poster displayed unaltered inside the centered screen panel.
<Picture 2> is 1-3-2.jpg, an activity poster shown unaltered in the same panel.
<Picture 3> is 1-3-3.jpg, an activity poster shown unaltered in the same panel.

summary:
[reference generation] The culture-and-tourism promotion segment: <Subject 1> narrates on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> as clean still images.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one small gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:04.200): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:04.200–00:08.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:08.300–00:12.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current poster blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp poster with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. At 00:04.200 the panel content cross-dissolves softly to <Picture 2>, and at 00:08.300 to <Picture 3>; each time the presenter, the panel frame and the layout remain identical and only the photo and its blurred background change. <Subject 1> (S1) speaks in a warm, friendly female voice at an easy pace, <d>[Chinese] 8月14号到31号，大家化身"文旅推荐官"，把研学营、云南之旅、青岛站好礼等活动转发朋友圈，</d> she lifts her tone on the title phrase, opens her palm toward the panel when listing the activities, and lets the final clause fall with a small smile before closing her mouth for the last half second. The camera stays locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P07 ｜ 上篇·第3场 文旅推广 B ｜ 6s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-3-4.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-3-4.jpg, an activity poster displayed unaltered inside the centered screen panel.

summary:
[reference generation] A short statistical tail to the culture-and-tourism segment: <Subject 1> delivers the participation and coverage sentence on camera while <Picture 1> stays clean inside the centered panel, followed by a held smile.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a nod are added.
<Picture 1> ([Shot 1] center panel): fully_preserved - displayed as-is, no deformation and no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is <Picture 1> blurred at 30–40 px, scaled to 110% with a 15% blue overlay; the centered rounded panel holds the sharp <Picture 1> with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with an engaged expression. <Picture 1> fills the centered rounded panel and pushes in slowly from 100% to 106%. <Subject 1> (S1) speaks in a warm, friendly female voice, keeping a steady unhurried rhythm and landing firmly on each figure, <d>[Chinese] 263名小伙伴参与，覆盖率90.6%！</d> She gives a single small nod as the numbers arrive, closes her mouth and holds a bright, settled smile for the remaining two and a half seconds while the panel continues its slow push-in. The camera is locked off with no movement.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P08 ｜ 上篇·第4场 中秋分享 A ｜ 8s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-4-1.jpg` → `1-4-2.jpg` → `1-4-3.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-4-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-4-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-4-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The opening of the Mid-Autumn sharing segment: <Subject 1> introduces the event and its dates on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> as clean stills.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a small gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.700): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.700–00:05.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:05.300–00:08.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a warm-leaning light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a soft, warm expression. <Picture 1> fills the centered rounded panel with a slow push-in. At 00:02.700 the panel content cross-dissolves to <Picture 2> and at 00:05.300 to <Picture 3>, the presenter, the panel frame and the layout staying identical each time. <Subject 1> (S1) speaks in a warm, friendly female voice at a gentle, unhurried pace, <d>[Chinese] 9月24号到30号，"中秋阖家团圆快乐分享活动"温暖上线，</d> she softens her tone on the event name and makes one small open-hand gesture toward the panel, then closes her mouth and holds a quiet smile into the final frame. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P09 ｜ 上篇·第4场 中秋分享 B ｜ 8s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-4-4.jpg` → `1-4-5.jpg` → `1-4-6.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-4-4.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-4-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-4-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The closing half of the Mid-Autumn segment: <Subject 1> describes how colleagues shared the holiday on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3>, ending on the participation figures.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a nod are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.700): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.700–00:05.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:05.300–00:08.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video keeps the warm-leaning light-blue corporate recap layout with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. At 00:02.700 the panel content cross-dissolves to <Picture 2> and at 00:05.300 to <Picture 3>, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an unhurried pace, <d>[Chinese] 大家用镜头记录团圆赏月的美好瞬间，310名小伙伴参与，覆盖率100%！</d> she brightens noticeably on the participation figure and gives a small proud nod, then closes her mouth and holds a warm smile through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P10 ｜ 上篇·第5场 国庆摄影 A ｜ 7s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-5-1.jpg` → `1-5-2.jpg` → `1-5-3.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-5-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-5-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-5-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The opening of the National Day photo segment: <Subject 1> announces the dates and the event name on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> as clean stills.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one small gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.300): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.300–00:04.700): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:04.700–00:07.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a brighter, more energetic expression. <Picture 1> fills the centered rounded panel with a slow push-in. At 00:02.300 the panel content cross-dissolves to <Picture 2> and at 00:04.700 to <Picture 3>, the presenter and layout staying identical. <Subject 1> (S1) speaks in a warm, friendly female voice with a slightly lifted, upbeat energy, <d>[Chinese] 10月1号到10号，"国庆爱我中华主题摄影活动"火热开展，</d> she emphasises the title phrase with a small raised-hand gesture and lets the last clause hang warmly before closing her mouth in the final half second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P11 ｜ 上篇·第5场 国庆摄影 B ｜ 9.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-5-4.jpg` → `1-5-5.jpg` → `1-5-6.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-5-4.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-5-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-5-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The closing half of the National Day segment: <Subject 1> describes the photo activities and reports the participation figures on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3>.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a nod are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.200): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.200–00:06.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:06.300–00:09.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video keeps the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with an upbeat expression. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. At 00:03.200 the panel content cross-dissolves to <Picture 2> and at 00:06.300 to <Picture 3>, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an easy pace, <d>[Chinese] 国旗合影、出游打卡，大家用照片表白祖国，310名小伙伴参与，覆盖率100%！</d> she punctuates the two activity phrases with small alternating hand gestures, lifts her tone on the participation figures and finishes with a warm, proud smile that she holds through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P12 ｜ 上篇·第6场 羽毛球活动 ｜ 11s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-6-1.jpg` → `1-6-2.jpg` → `1-6-3.jpg` → `1-6-4.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-6-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-6-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-6-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 1-6-4.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The badminton segment: <Subject 1> reports the season and the match count on camera with lively energy while the centered panel cycles through four clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two small gestures are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.700): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.700–00:05.500): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:05.500–00:08.300): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:08.300–00:11.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a livelier sports-segment energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with an energetic, cheerful expression. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:02.700, to <Picture 3> at 00:05.500 and to <Picture 4> at 00:08.300, with the presenter, panel frame and layout unchanged each time. <Subject 1> (S1) speaks in a warm, friendly female voice with a light, sporty lift, <d>[Chinese] 10月到12月，羽毛球活动火热开打，24场比赛轮番上演，大家挥拍切磋、以球会友，越打越有活力！</d> she makes two compact hand gestures on the match count and the "swing and befriend" phrase, brightening toward the end, then closes her mouth and holds a lively smile through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P13 ｜ 上篇·第7场 安全逃生技能提升 ｜ 13.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-7-1.jpg` → `1-7-2.jpg` → `1-7-3.jpg` → `1-7-4.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-7-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-7-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-7-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 1-7-4.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The safety-escape training segment: <Subject 1> reports on camera in a more serious, reassuring tone while the centered panel cycles through four clean still photographs of the drill.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a nod are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.400): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.400–00:06.800): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:06.800–00:10.100): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:10.100–00:13.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a slightly more serious, reassuring tone. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a calm, steady expression. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. The panel cross-dissolves to <Picture 2> at 00:03.400, to <Picture 3> at 00:06.800 and to <Picture 4> at 00:10.100, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice, slightly lower and more measured than in the previous segments, <d>[Chinese] 10月23号的安全逃生技能提升活动，让大家把救命本领练在平时，147名小伙伴参与，实现防毒面具部门员工全覆盖。</d> she gives a firm small nod on the phrase about practising life-saving skills, keeps her hands calm and low, and closes with a reassuring smile held through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P14 ｜ 上篇·第8场 高科技企业交流 A ｜ 7.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-8-1.jpg` → `1-8-2.jpg` → `1-8-3.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-8-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-8-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-8-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The opening of the tech-company exchange segment: <Subject 1> names the date and the visit on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> as clean stills.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one small gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.500): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.500–00:05.000): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:05.000–00:07.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a composed, professional expression. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:02.500 and to <Picture 3> at 00:05.000, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an even, unhurried pace, <d>[Chinese] 11月13号，部门工会组织大家走进华为练秋湖研发中心交流，</d> she opens one palm toward the panel on the phrase about the visit and closes her mouth with a small nod in the final half second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P15 ｜ 上篇·第8场 高科技企业交流 B ｜ 11.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-8-4.jpg` → `1-8-5.jpg` → `1-8-6.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-8-4.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-8-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-8-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The closing half of the tech-company exchange segment: <Subject 1> describes the submitted AI proposals and reports the participation figures on camera while the centered panel cycles through three clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a nod are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.800): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.800–00:07.700): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:07.700–00:11.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video keeps the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. The panel cross-dissolves to <Picture 2> at 00:03.800 and to <Picture 3> at 00:07.700, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an unhurried pace, <d>[Chinese] 小伙伴们还提交了运用AI推进零售业务的思考文稿，308名小伙伴参与，覆盖率99.6%！</d> she accents the key nouns with two small hand beats and gives a clear nod when the coverage figure lands, then holds a bright smile through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P16 ｜ 上篇·第9场 "迈步强身，共赴新程"健步走 ｜ 11.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-9-1.jpg` → `1-9-2.jpg` → `1-9-3.jpg` → `1-9-4.jpg` → `1-9-5.jpg` → `1-9-6.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-9-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-9-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-9-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 1-9-4.jpg, an activity photograph shown unaltered in the same panel.
<Picture 5> is 1-9-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 6> is 1-9-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The walking-challenge segment: <Subject 1> reports the dates, the step target and the participation figures on camera while the centered panel cycles quickly through six clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two small gestures are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.900): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.900–00:03.800): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.800–00:05.800): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.800–00:07.700): fully_preserved - displayed as-is.
<Picture 5> ([Shot 1] center panel, 00:07.700–00:09.600): fully_preserved - displayed as-is.
<Picture 6> ([Shot 1] center panel, 00:09.600–00:11.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a brisk, healthy energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a bright, energetic expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves in turn to <Picture 2> at 00:01.900, <Picture 3> at 00:03.800, <Picture 4> at 00:05.800, <Picture 5> at 00:07.700 and <Picture 6> at 00:09.600, each dissolve lasting about 0.4 s while the presenter, panel frame and layout stay identical. <Subject 1> (S1) speaks in a warm, friendly female voice with an upbeat rhythm, <d>[Chinese] 11月20号到25号的健步走活动，3000步打卡，313名小伙伴全员参与，一起迈步强身，共赴新程！</d> she lifts her hand briefly on the step target and finishes with a confident, forward-leaning smile held through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P17 ｜ 上篇·第10场 总行机关工会活动 A ｜ 10.5s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-10-1.jpg` → `1-10-2.jpg` → `1-10-3.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-10-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-10-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-10-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The opening of the head-office union segment: <Subject 1> lists the year-round points-based activities on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> as clean stills.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two small listing gestures are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.500): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.500–00:07.000): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:07.000–00:10.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a warm, informative expression. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:03.500 and to <Picture 3> at 00:07.000, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an unhurried pace, counting the items with a light rhythmic lilt and a small open-palm beat on each, <d>[Chinese] 今年总行机关工会还开展了春节、妇女节、生日、健康管理季系列等送积分活动，合计约5100积分；</d> she keeps her hand raised slightly at the semicolon, signalling that more follows, and holds a steady expression through the last frame. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P18 ｜ 上篇·第10场 总行机关工会活动 B ｜ 11s ｜ T1 姣姣
**上传顺序**：`姣姣.jpg` → `1-10-4.jpg` → `1-10-5.jpg` → `1-10-6.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 1-10-4.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 1-10-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 1-10-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The closing half of the head-office union segment: <Subject 1> runs through the organisation's online and offline activities and lands on a year-round summary while the centered panel cycles through three clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two small gestures are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.700): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.700–00:07.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:07.300–00:11.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video keeps the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel with a slow push-in from 100% to 106%. The panel cross-dissolves to <Picture 2> at 00:03.700 and to <Picture 3> at 00:07.300, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a warm, friendly female voice at an unhurried pace, moving through the list of activities with compact hand beats and lifting her tone toward the closing phrase, <d>[Chinese] 并组织了乡村振兴、观赛观剧、八段锦、书法大赛、电竞大赛、员工心理关爱等线上线下活动，精彩贯穿全年！</d> she arrives on the last phrase with a bright, proud smile and holds it through the final second while the panel continues its slow push-in. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P19 ｜ 下篇·篇章转场（无台词） ｜ 6s ｜ T0
**上传顺序**：`姣姣.jpg` → `小鹿.png`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.

summary:
[reference generation] A silent hand-over between the two halves of the film: <Subject 2> fades in at the lower-right corner while <Subject 1> waves goodbye at the lower-left, a full-frame light sweep wipes across, both fade out, and <Subject 2> reappears alone at the lower-left corner and settles with a wave.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only a wave, a fade-out and blinking are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only fade-in, fade-out, a wave and blinking are added.

detailed_description:
The target video uses a clean corporate motion-graphics look in a light-blue palette with #1E5EFF accents, the same background as the film's opening: a soft blue gradient from pale ice-blue at the edges to deeper blue at the center, with fine light particles drifting slowly and a faint luminous band flowing across the upper third; the middle of the frame stays clear. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 2> fades in at the lower-right corner from the waist up, about one fifth of the frame width, smiling and raising one hand in a light wave, while <Subject 1> stands at the lower-left corner at the same size, also smiling and waving. At 00:01.500 a bright horizontal band of light sweeps across the full frame from left to right, brightening everything it passes and softening the edges into a glow; during the sweep both presenters fade out completely. At 00:02.500 <Subject 2> fades back in alone at the lower-left corner and settles into place, facing the camera with a bright, welcoming smile and one small wave, staying there until the last frame. No one speaks; mouths stay closed and expressions stay natural. The camera is locked off; the only motion is the particle drift, the light sweep and the fades.

overall_soundscape:
A soft, airy room tone with a gentle whoosh as the light band passes, then the same quiet tone to the end; no voices.
non_diegetic_music:
N/A
```

---

### P20 ｜ 下篇·第1场 全年常设·四大社团 A ｜ 9s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-1-1.jpg` → `2-1-2.jpg` → `2-1-3.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-1-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-1-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-1-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The opening of the market-staff half: <Subject 1> takes over as the sole presenter in the lower-left corner and introduces the four year-round clubs while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3>.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one small gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.000): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.000–00:06.000): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:06.000–00:09.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a bright, lively expression; the lower-right corner stays empty. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:03.000 and to <Picture 3> at 00:06.000, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice at an easy, conversational pace, <d>[Chinese] 接下来我与大家一起回顾一下市场化员工的精彩活动！首先是贯穿全年的四大社团：</d> she gives a light welcoming nod on the opening clause, opens one palm toward the panel, and holds her mouth slightly open with an anticipatory smile on the final colon so the list can follow. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P21 ｜ 下篇·第1场 全年常设·四大社团 B ｜ 7.5s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-1-4.jpg` → `2-1-5.jpg` → `2-1-6.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-1-4.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-1-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-1-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The club list itself: <Subject 1> names the four clubs and their weekly rhythm on camera while the centered panel cycles through <Picture 1>, <Picture 2> and <Picture 3> with soft dissolves.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one playful gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.500): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.500–00:05.000): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:05.000–00:07.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video keeps the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:02.500 and to <Picture 3> at 00:05.000, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice, ticking off the four clubs with light finger beats and a playful lift on the closing line, <d>[Chinese] 手工、咖啡拉花、游泳和瑜伽，每周活动不断线，总有一款适合你！</d> she ends with a friendly, slightly teasing smile and a small tilt of the head, holding that pose through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P22 ｜ 下篇·第2场 "三八"女生节关爱活动 ｜ 8.5s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-2-1.jpg` → `2-2-2.jpg` → `2-2-3.jpg` → `2-2-4.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-2-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-2-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-2-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-2-4.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The Women's Day segment: <Subject 1> describes the care activities on camera while the centered panel cycles through four clean still photographs with soft dissolves.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one warm gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:02.100): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:02.100–00:04.300): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:04.300–00:06.400): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:06.400–00:08.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a soft, warm tone. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a warm, gentle expression. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:02.100, to <Picture 3> at 00:04.300 and to <Picture 4> at 00:06.400, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice, softened into a warmer register, <d>[Chinese] 3月8日女生节，工会为女小伙伴们送上暖心关爱，让美丽与快乐一路相伴！</d> she presses one hand lightly toward her chest on the care phrase and finishes with a bright, affectionate smile held through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P23 ｜ 下篇·第3场 春、秋徒步活动 ｜ 7s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-3-1.jpg` → `2-3-2.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-3-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-3-2.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The spring-and-autumn hiking segment: <Subject 1> gives one short line on camera while the centered panel shows <Picture 1> and dissolves once to <Picture 2>.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one relaxed gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.500): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.500–00:07.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and an open, outdoorsy mood. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a light, relaxed expression. <Picture 1> fills the centered rounded panel and pushes in from 100% to 106%. The panel cross-dissolves to <Picture 2> at 00:03.500, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice at a relaxed pace, <d>[Chinese] 春、秋徒步活动，大家用脚步丈量四季，在山水之间放飞心情！</d> she makes one sweeping open-hand gesture on the phrase about measuring the seasons and ends with an easy, contented smile held through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P24 ｜ 下篇·第4场 家庭日活动 ｜ 9s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-4-1.jpg` → `2-4-2.jpg` → `2-4-3.jpg` → `2-4-4.jpg` → `2-4-5.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-4-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-4-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-4-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-4-4.jpg, an activity photograph shown unaltered in the same panel.
<Picture 5> is 2-4-5.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The family-day segment: <Subject 1> describes the gathering on camera while the centered panel cycles through five clean still photographs with soft dissolves.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one warm gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.800): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.800–00:03.600): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.600–00:05.400): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.400–00:07.200): fully_preserved - displayed as-is.
<Picture 5> ([Shot 1] center panel, 00:07.200–00:09.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a warm, cosy tone. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a happy, warm expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves in turn to <Picture 2> at 00:01.800, <Picture 3> at 00:03.600, <Picture 4> at 00:05.400 and <Picture 5> at 00:07.200, each dissolve about 0.4 s, with the presenter, panel frame and layout identical throughout. <Subject 1> (S1) speaks in a bright, lively young female voice with a warm smile in the voice, <d>[Chinese] 5月30日家庭日，小伙伴们带着家人欢聚一堂，欢声笑语里满是幸福的味道！</d> she opens both hands outward on the gathering phrase and closes with a delighted, slightly shy smile held through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P25 ｜ 下篇·第5场 儿童节活动 ｜ 7.5s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-5-1.jpg` → `2-5-2.jpg` → `2-5-3.jpg` → `2-5-4.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-5-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-5-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-5-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-5-4.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The Children's Day segment: <Subject 1> delivers one playful line on camera while the centered panel cycles through four clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one playful gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.900): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.900–00:03.800): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.800–00:05.600): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.600–00:07.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a light, playful tone. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a bright, playful expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves to <Picture 2> at 00:01.900, <Picture 3> at 00:03.800 and <Picture 4> at 00:05.600, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice with a cheerful bounce, <d>[Chinese] 6月1日儿童节，大朋友小朋友一起过节，童心未泯，快乐加倍！</d> she gives a small playful shoulder lift on the final phrase and holds a delighted grin through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P26 ｜ 下篇·第6场 各团队自助活动 ｜ 9s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-6-1.jpg` → `2-6-2.jpg` → `2-6-3.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-6-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-6-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-6-3.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The self-organised team-activity segment: <Subject 1> describes the teams' own events on camera while the centered panel cycles through three clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two small beats are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:03.000): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:03.000–00:06.000): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:06.000–00:09.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a lively, hands-on energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with an animated expression. <Picture 1> fills the centered rounded panel with a slow push-in. The panel cross-dissolves to <Picture 2> at 00:03.000 and to <Picture 3> at 00:06.000, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice with quick, playful emphasis, <d>[Chinese] 9月到10月，各团队自助活动精彩上演，自己策划、自己参与，玩出花样、聚出默契！</d> she taps her fingers twice in the air on the parallel "plan it, join it" phrases and finishes with a confident, lively smile held through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P27 ｜ 下篇·第7场 厨王争霸 ｜ 9.5s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-7-1.jpg` → `2-7-2.jpg` → `2-7-3.jpg` → `2-7-4.jpg` → `2-7-5.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-7-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-7-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-7-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-7-4.jpg, an activity photograph shown unaltered in the same panel.
<Picture 5> is 2-7-5.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The cooking-competition segment: <Subject 1> narrates on camera with relish while the centered panel cycles through five clean still photographs of the contest and its dishes.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one lively gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.900): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.900–00:03.800): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.800–00:05.700): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.700–00:07.600): fully_preserved - displayed as-is.
<Picture 5> ([Shot 1] center panel, 00:07.600–00:09.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a warm, appetising energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a lively, mouth-watering expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves to <Picture 2> at 00:01.900, <Picture 3> at 00:03.800, <Picture 4> at 00:05.700 and <Picture 5> at 00:07.600, with the presenter, panel frame and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice with a savouring lift on the cooking verbs, <d>[Chinese] 10月24日厨王争霸，小伙伴们大显身手，煎炒烹炸样样行，舌尖上的工会欢乐多多！</d> she makes one quick flipping gesture on the cooking phrase and closes with a delighted smile held through the final second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P28 ｜ 下篇·第8场 健步行活动 ｜ 7.5s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-8-1.jpg` → `2-8-2.jpg` → `2-8-3.jpg` → `2-8-4.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-8-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-8-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-8-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-8-4.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The walking-event segment: <Subject 1> delivers one brisk line on camera while the centered panel cycles through four clean still photographs.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and one brisk gesture are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.900): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.900–00:03.800): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.800–00:05.600): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.600–00:07.500): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a brisk, outdoorsy energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a bright, active expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves to <Picture 2> at 00:01.900, <Picture 3> at 00:03.800 and <Picture 4> at 00:05.600, with the presenter and layout unchanged. <Subject 1> (S1) speaks in a bright, lively young female voice with a springy rhythm, <d>[Chinese] 11月19日健步行，大家迈开双腿、走出健康，一路欢歌一路前行！</d> she swings one hand forward on the walking phrase and closes with an energetic smile held through the last second. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P29 ｜ 下篇·第9场 骑行活动 ｜ 11s ｜ T1 小鹿
**上传顺序**：`小鹿.png` → `2-9-1.jpg` → `2-9-2.jpg` → `2-9-3.jpg` → `2-9-4.jpg` → `2-9-5.jpg` → `2-9-6.jpg`

```text
subject_definitions:
<Subject 1> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 2-9-1.jpg, an activity photograph displayed unaltered inside the centered screen panel.
<Picture 2> is 2-9-2.jpg, an activity photograph shown unaltered in the same panel.
<Picture 3> is 2-9-3.jpg, an activity photograph shown unaltered in the same panel.
<Picture 4> is 2-9-4.jpg, an activity photograph shown unaltered in the same panel.
<Picture 5> is 2-9-5.jpg, an activity photograph shown unaltered in the same panel.
<Picture 6> is 2-9-6.jpg, an activity photograph shown unaltered in the same panel.

summary:
[reference generation] The cycling segment and the last line of the market-staff half: <Subject 1> describes the ride on camera while the centered panel cycles through six clean still photographs with soft dissolves.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and two sweeping gestures are added.
<Picture 1> ([Shot 1] center panel, 00:00–00:01.800): fully_preserved - displayed as-is.
<Picture 2> ([Shot 1] center panel, 00:01.800–00:03.700): fully_preserved - displayed as-is.
<Picture 3> ([Shot 1] center panel, 00:03.700–00:05.500): fully_preserved - displayed as-is.
<Picture 4> ([Shot 1] center panel, 00:05.500–00:07.300): fully_preserved - displayed as-is.
<Picture 5> ([Shot 1] center panel, 00:07.300–00:09.200): fully_preserved - displayed as-is.
<Picture 6> ([Shot 1] center panel, 00:09.200–00:11.000): fully_preserved - displayed as-is, no deformation, no added elements.

detailed_description:
The target video uses the clean corporate recap layout in a light-blue palette with #1E5EFF accents on #E8F1FF and a free, fast-moving energy. The background is the current photo blurred at 30–40 px, scaled to 110% and overlaid with 15% blue; the centered rounded panel holds the sharp photo with a soft drop shadow; the presenter stands alone in the lower-left corner. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner from the waist up at about one fifth of the frame width, facing the camera with a bright, exhilarated expression. <Picture 1> fills the centered rounded panel and the panel cross-dissolves to <Picture 2> at 00:01.800, <Picture 3> at 00:03.700, <Picture 4> at 00:05.500, <Picture 5> at 00:07.300 and <Picture 6> at 00:09.200, each dissolve about 0.4 s, with the presenter, panel frame and layout unchanged throughout. <Subject 1> (S1) speaks in a bright, lively young female voice with a sense of forward motion, <d>[Chinese] 11月21日骑行活动，车轮飞转、御风而行，绿道上留下我们活力满满的身影！</d> she makes two small forward circling gestures on the riding phrases and closes with a bright, energetic smile held through the final two seconds. The camera is locked off.

overall_soundscape:
Quiet indoor room tone throughout, no other sound events.
non_diegetic_music:
N/A
```

---

### P30 ｜ 片尾·第1幕 双人同框·趣味运动会 ｜ 12.5s ｜ T0
**上传顺序**：`姣姣.jpg` → `小鹿.png` → `主视觉.jpg`（趣味运动会主视觉，需求方提供）

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Picture 1> is 主视觉.jpg, the sports-day key visual supplied by the client, displayed unaltered inside the centered screen panel.

summary:
[reference generation] The closing section opens: <Subject 1> at the lower-left and <Subject 2> at the lower-right speak in turn and then together, while <Picture 1> is shown unaltered in the centered rounded panel and the background is the same visual blurred and tinted deep blue with a warm golden light.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a small gesture are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only speech motion and a small wave are added.
<Picture 1> ([Shot 1] center panel): fully_preserved - displayed as-is, no redrawing, no cropping of elements, no deformation, no added text.

detailed_description:
The target video shifts into a warmer, more ceremonial version of the recap layout: the full-frame background is <Picture 1> blurred at 30–40 px, scaled to 110% and overlaid with deep blue and a soft golden glow rising from the bottom edge; the centered rounded panel holds the sharp <Picture 1> with a soft drop shadow; the two presenters stand in the lower corners. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands in the lower-left corner and <Subject 2> in the lower-right corner, both from the waist up at about one fifth of the frame width each, facing the camera. <Picture 1> fills the centered rounded panel and breathes gently, a very slow push-in from 100% to 105% with a faint light sweep drifting across it. <Subject 1> (S1) speaks first in a warm, friendly female voice, softening into a reflective tone, <d>[Chinese] 重温完这一年的美好时光，今天，我们相聚在这里——</d> she opens one palm toward the panel and lets the clause hang. <Subject 2> (S2) answers immediately in a bright, lively young female voice with lifted energy, <d>[Chinese] 一起参加趣味运动会！</d> she raises a hand in a small celebratory gesture. The two then deliver the closing line together with matched timing and full energy, <d>[Chinese] 数智赋能个金，运动凝聚人心！</d> after which both keep smiling, <Subject 2> gives a light wave, and they hold that pose through the final two and a half seconds while the golden glow keeps drifting. The camera is locked off.

overall_soundscape:
A warm, airy room tone with a faint low shimmer from the golden glow; no other sound events.
non_diegetic_music:
N/A
```

---

### P31 ｜ 片尾·第2幕 领导寄语 ｜ 7s ｜ T3
**上传顺序**：`姣姣.jpg` → `小鹿.png` → `陈总.jpg` → `宋总.jpg` → `李总.jpg` → `杜总.jpg` → `刘总.jpg` → `王总.jpg`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.
<Subject 3> is 陈总, the cartoon executive figure shown in 陈总.jpg, placed first from the left.
<Subject 4> is 宋总, the cartoon executive figure shown in 宋总.jpg, placed second from the left.
<Subject 5> is 李总, the cartoon executive figure shown in 李总.jpg, placed third from the left.
<Subject 6> is 杜总, the cartoon executive figure shown in 杜总.jpg, placed fourth from the left.
<Subject 7> is 刘总, the cartoon executive figure shown in 刘总.jpg, placed fifth from the left.
<Subject 8> is 王总, the cartoon executive figure shown in 王总.jpg, placed sixth from the left.
Every one of <Subject 3> to <Subject 8> keeps the cartoon style, face, proportions and outfit of its own reference image exactly, with no added, removed or redesigned features.

summary:
[reference generation] The leadership greeting: on a deep-blue background with golden light rising from below, <Subject 3> to <Subject 8> slide in as a horizontal row of six cartoon figures and wave, while <Subject 1> stays at the lower-left corner and <Subject 2> at the lower-right; the six figures deliver one line in unison without lip sync.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only a light wave and blinking are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only a light wave and blinking are added.
<Subject 3> ([Shot 1] leftmost of the row): fully_preserved - cartoon style, face and outfit follow 陈总.jpg; only a slide-in and a gentle wave are added.
<Subject 4> ([Shot 1] second from left): fully_preserved - cartoon style, face and outfit follow 宋总.jpg; only a slide-in and a gentle wave are added.
<Subject 5> ([Shot 1] third from left): fully_preserved - cartoon style, face and outfit follow 李总.jpg; only a slide-in and a gentle wave are added.
<Subject 6> ([Shot 1] fourth from left): fully_preserved - cartoon style, face and outfit follow 杜总.jpg; only a slide-in and a gentle wave are added.
<Subject 7> ([Shot 1] fifth from left): fully_preserved - cartoon style, face and outfit follow 刘总.jpg; only a slide-in and a gentle wave are added.
<Subject 8> ([Shot 1] rightmost of the row): fully_preserved - cartoon style, face and outfit follow 王总.jpg; only a slide-in and a gentle wave are added.

detailed_description:
The target video uses a ceremonial closing look: a deep-blue background with golden and blue beams of light rising from the bottom edge, fine light particles drifting upward and a broad soft halo spreading from the center, with the middle of the frame kept clear and cinematic. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] The frame opens on the empty deep-blue golden background. Between 00:00.000 and 00:01.500 the six cartoon figures slide in one after another from the left edge into a single horizontal row across the upper-middle of the frame, in this order: <Subject 3>, <Subject 4>, <Subject 5>, <Subject 6>, <Subject 7>, <Subject 8>, each arriving with a small settling bounce and then standing still, their bodies stable and faces unchanged. <Subject 1> stays at the lower-left corner and <Subject 2> at the lower-right corner throughout, both smiling and giving a light wave. At 00:01.800 <Subject 3> to <Subject 8> speak one line together as a single group voice (S3), warm and full, <d>[Chinese] 一起向未来！</d> their mouths do not move and no lip sync is performed; only a slight synchronized sway and one gentle raised-hand wave accompany the line. Everyone holds the pose, smiling, through the final three seconds while the golden particles keep rising. The camera is locked off with no movement.

overall_soundscape:
A deep, spacious ambience with a soft rising shimmer from the golden light; no other sound events.
non_diegetic_music:
N/A
```

---

### P32 ｜ 片尾·第3幕 落版（无台词） ｜ 8s ｜ T4
**上传顺序**：`姣姣.jpg` → `小鹿.png`

```text
subject_definitions:
<Subject 1> is 姣姣, the female presenter shown in 姣姣.jpg; every visible characteristic follows 姣姣.jpg exactly and is neither added to, removed, nor reinterpreted.
<Subject 2> is 小鹿, the female presenter shown in 小鹿.png; every visible characteristic follows 小鹿.png exactly and is neither added to, removed, nor reinterpreted.

summary:
[reference generation] The end card: on the deep-blue background with golden light, <Subject 1> at the lower-left and <Subject 2> at the lower-right wave to camera while the center of the frame stays completely empty for the closing titles to be added later.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only waving and blinking are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - identity and framing match the reference image; only waving and blinking are added.

detailed_description:
The target video uses a ceremonial end-card look: a deep-blue background with golden and blue beams rising from the bottom edge, fine golden particles drifting slowly upward and a soft halo spreading outward from the center, the middle third of the frame deliberately left empty and clean so titles can be laid over it later. No text, subtitles, captions, watermarks, logos or numbers appear anywhere in the frame.
[Shot 1] <Subject 1> stands at the lower-left corner and <Subject 2> at the lower-right corner, both from the waist up at about one fifth of the frame width, facing the camera with warm, happy smiles. They raise their hands and wave gently and repeatedly to the audience, blinking naturally, occasionally turning their heads slightly toward the center of the frame. Neither speaks; their mouths stay closed. The golden particles keep rising and the halo slowly expands through the final frame. The camera is locked off; no zoom, no pan, no other subject enters the frame.

overall_soundscape:
A deep, spacious ambience with a soft rising shimmer; no voices and no other sound events.
non_diegetic_music:
N/A
```

---

## 四、分段总表

| 段号 | 内容 | 说话人 | 时长 | 累计时间码 | 参考图 |
|---|---|---|---|---|---|
| P01 | 片头 A 双人问候 | 姣姣 / 小鹿 | 8.0s | 0:00–0:08 | 姣姣、小鹿 |
| P02 | 片头 B 开场词 | 姣姣 / 齐声 | 10.0s | 0:08–0:18 | 姣姣、小鹿 |
| P03 | 上1 安全知识竞赛 A | 姣姣 | 10.0s | 0:18–0:28 | 1-1-1 |
| P04 | 上1 安全知识竞赛 B | 姣姣 | 11.5s | 0:28–0:39.5 | 1-1-2 |
| P05 | 上2 AI 科技竞赛 | 姣姣 | 11.5s | 0:39.5–0:51 | 1-2-1、1-2-2 |
| P06 | 上3 文旅推广 A | 姣姣 | 12.5s | 0:51–1:03.5 | 1-3-1～3 |
| P07 | 上3 文旅推广 B | 姣姣 | 6.0s | 1:03.5–1:09.5 | 1-3-4 |
| P08 | 上4 中秋分享 A | 姣姣 | 8.0s | 1:09.5–1:17.5 | 1-4-1～3 |
| P09 | 上4 中秋分享 B | 姣姣 | 8.0s | 1:17.5–1:25.5 | 1-4-4～6 |
| P10 | 上5 国庆摄影 A | 姣姣 | 7.0s | 1:25.5–1:32.5 | 1-5-1～3 |
| P11 | 上5 国庆摄影 B | 姣姣 | 9.5s | 1:32.5–1:42 | 1-5-4～6 |
| P12 | 上6 羽毛球 | 姣姣 | 11.0s | 1:42–1:53 | 1-6-1～4 |
| P13 | 上7 安全逃生 | 姣姣 | 13.5s | 1:53–2:06.5 | 1-7-1～4 |
| P14 | 上8 高科技交流 A | 姣姣 | 7.5s | 2:06.5–2:14 | 1-8-1～3 |
| P15 | 上8 高科技交流 B | 姣姣 | 11.5s | 2:14–2:25.5 | 1-8-4～6 |
| P16 | 上9 健步走 | 姣姣 | 11.5s | 2:25.5–2:37 | 1-9-1～6 |
| P17 | 上10 总行机关 A | 姣姣 | 10.5s | 2:37–2:47.5 | 1-10-1～3 |
| P18 | 上10 总行机关 B | 姣姣 | 11.0s | 2:47.5–2:58.5 | 1-10-4～6 |
| P19 | 篇章转场（无台词） | — | 6.0s | 2:58.5–3:04.5 | 姣姣、小鹿 |
| P20 | 下1 四大社团 A | 小鹿 | 9.0s | 3:04.5–3:13.5 | 2-1-1～3 |
| P21 | 下1 四大社团 B | 小鹿 | 7.5s | 3:13.5–3:21 | 2-1-4～6 |
| P22 | 下2 女生节 | 小鹿 | 8.5s | 3:21–3:29.5 | 2-2-1～4 |
| P23 | 下3 春秋徒步 | 小鹿 | 7.0s | 3:29.5–3:36.5 | 2-3-1、2 |
| P24 | 下4 家庭日 | 小鹿 | 9.0s | 3:36.5–3:45.5 | 2-4-1～5 |
| P25 | 下5 儿童节 | 小鹿 | 7.5s | 3:45.5–3:53 | 2-5-1～4 |
| P26 | 下6 团队自助 | 小鹿 | 9.0s | 3:53–4:02 | 2-6-1～3 |
| P27 | 下7 厨王争霸 | 小鹿 | 9.5s | 4:02–4:11.5 | 2-7-1～5 |
| P28 | 下8 健步行 | 小鹿 | 7.5s | 4:11.5–4:19 | 2-8-1～4 |
| P29 | 下9 骑行 | 小鹿 | 11.0s | 4:19–4:30 | 2-9-1～6 |
| P30 | 片尾1 趣味运动会 | 姣姣 / 小鹿 | 12.5s | 4:30–4:42.5 | 姣姣、小鹿、主视觉 |
| P31 | 片尾2 领导寄语 | 6 位领导齐声 | 7.0s | 4:42.5–4:49.5 | 姣姣、小鹿、6 位领导 |
| P32 | 片尾3 落版（无台词） | — | 8.0s | 4:49.5–4:57.5 | 姣姣、小鹿 |

**合计 297.5s ≈ 4 分 57.5 秒**（原稿 273s；放缓语速 + 补呼吸停顿后自然延长 24.5s，仍在需求文件给的 4:33–4:55 弹性区间附近）。

---

## 五、制作衔接与注意事项

1. **语速**：全片按约 **4.5 字/秒**（270 字/分）规划，比原稿的 5 字/秒慢约 10%，每段留 1–2 秒呼吸与停留。实际以 TTS / 生成结果为准，若某段偏长，优先压缩该段的尾部停留，不要再加速语速。
2. **照片张数口径**：本稿按分镜表执行——S10 总行机关用 6 张（需求清单写 5 张）、S13 女生节用 4 张（需求清单写 6 张），全片共 85 张。这两处差异需要需求方确认，确认后只需替换对应段的图片清单，标签结构不用改。
3. **5 处切点落在逗号从句**：P06→P07、P08→P09、P10→P11、P14→P15、P17→P18 是为控制单段 ≤15 秒而在从句处断开。剪辑时在这 5 个接点做 80–120ms 音频交叉淡化、保留 0.2s 自然停顿，听感即为一次换气；其余 27 处切点都在句号或感叹号处，无需处理。
4. **文字全部后期**：所有分段的画面内均不应出现任何文字，顶部篇章名、顶部字幕条、底部台词字幕、左上水印、落版字幕，全部在剪辑阶段叠加。若某个分段仍然渗出了文字，直接用该段提示词重跑，不要用局部涂抹修。
5. **配乐轨道**：BGM-A（轻快励志，BPM 100–120，人声段 -18dB）铺 P01–P29，即 **0:00–4:30**；BGM-B（昂扬大气，渐强推起）从 P30 起铺到 P32，即 **4:30–4:57.5**，最后 2 秒渐收。因与 P30 的对位时间较原稿推迟了 28 秒，落版停留时间也相应变短，若希望落版更从容，可把 P32 延长到 10 秒。
6. **与数字人方案的关系**：原脚本 2.5 / 2.7 规定数字人与真人照片不交给视频模型。本套按先生的要求改为 Ref2VA 直出整帧，**照片在画面内始终是未被重绘的静态图**，人物只锁参考图一致性。若某几段人像稳定性不达标，建议只把这几个讲解段回退到「数字人平台 + 照片 Ken Burns」，过场与空镜段（P19、P30–P32）继续走 Ref2VA，两套可混剪，版式一致就能对上。
7. **台词口径**：口播文本逐字沿用原稿，仅去掉了原文档里作为标注用的「(姣姣.jpg)」「(小鹿.png)」括号内容；P31 的 6 位领导不做口型同步，只挥手，用多人齐声。
8. **主视觉**：P30 面板内的 `主视觉.jpg` 是静态微推版本。若 MV-01 轻动效已经单独生成，可把 P30 的面板内容整块替换为 MV-01，其余不变；若未生成，就按当前提示词的「呼吸感 + 缓慢推进」直接用。

