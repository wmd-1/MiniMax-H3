# 2026 年度个金部/消保部/数经中心工会活动回顾 · H3 Ref2VA 分段生成提示词

## 0. 使用说明

- 模式：Ref2VA 全参考。全片拆为 27 段，每段独立生成，单段 5–15 秒；每段均为六段式结构（subject_definitions → summary → retention_analysis → detailed_description → overall_soundscape → non_diegetic_music）。
- 参考图：每段开头的「参考图上传顺序」就是 `<Picture N>` 的编号，必须按该顺序上传。角色图只用于保持一致性，提示词里不描述角色外貌。
- 文字：字幕条、水印、主题字幕、片尾字幕均交给视频模型生成，提示词内以英文双引号给出原文；仅底部台词字幕不生成（后期叠加），每段提示词已声明 no dialogue subtitles。
- 转场：光扫、光爆、叠化由剪辑软件完成，不写入生成提示词；涉及角色位置变化的段落（Seg 15、Seg 25）已在段内说明。
- 语速：按约 4.5 字/秒规划（原稿 5 字/秒），提示词中写明 relaxed, moderate pace。总时长 291 秒 ≈ 4 分 51 秒，落在原稿预计的 4:33–4:55 区间内。
- 台词：逐字沿用原稿，只去掉台词中的 (xxx.jpg / xxx.png) 文件标注。

## 1. 分段总表

| 段 | 原场次 | 模板 | 时长 | 参考图（按上传顺序） | 台词 |
|---|---|---|---|---|---|
| 01 | S00 片头·双人开场 | T0 | 15s | jiaojiao.jpg / xiaolu.png | 姣姣、小鹿、合诵 |
| 02 | S01 上篇第1场（前半） | T1 姣姣 | 9s | jiaojiao.jpg / 1-1-1.jpg | 姣姣 |
| 03 | S01 上篇第1场（后半） | T1 姣姣 | 11s | jiaojiao.jpg / 1-1-2.jpg | 姣姣 |
| 04 | S02 上篇第2场 AI科技知识竞赛 | T1 姣姣 | 12s | jiaojiao.jpg / 1-2-1 / 1-2-2 | 姣姣 |
| 05 | S03 上篇第3场 文旅推广 | T1 姣姣 | 15s | jiaojiao.jpg / 1-3-1 ～ 1-3-4 | 姣姣 |
| 06 | S04 上篇第4场 中秋分享 | T1 姣姣 | 15s | jiaojiao.jpg / 1-4-1 ～ 1-4-6 | 姣姣 |
| 07 | S05 上篇第5场 国庆摄影 | T1 姣姣 | 15s | jiaojiao.jpg / 1-5-1 ～ 1-5-6 | 姣姣 |
| 08 | S06 上篇第6场 羽毛球 | T1 姣姣 | 12s | jiaojiao.jpg / 1-6-1 ～ 1-6-4 | 姣姣 |
| 09 | S07 上篇第7场 安全逃生 | T1 姣姣 | 14s | jiaojiao.jpg / 1-7-1 ～ 1-7-4 | 姣姣 |
| 10 | S08 上篇第8场（前半） | T1 姣姣 | 8s | jiaojiao.jpg / 1-8-1 ～ 1-8-3 | 姣姣 |
| 11 | S08 上篇第8场（后半） | T1 姣姣 | 12s | jiaojiao.jpg / 1-8-4 ～ 1-8-6 | 姣姣 |
| 12 | S09 上篇第9场 健步走 | T1 姣姣 | 12s | jiaojiao.jpg / 1-9-1 ～ 1-9-6 | 姣姣 |
| 13 | S10 上篇第10场（前半） | T1 姣姣 | 11s | jiaojiao.jpg / 1-10-1 ～ 1-10-3 | 姣姣 |
| 14 | S10 上篇第10场（后半） | T1 姣姣 | 11s | jiaojiao.jpg / 1-10-4 ～ 1-10-6 | 姣姣 |
| 15 | S11 篇章转场·交棒 | T0 | 5s | jiaojiao.jpg / xiaolu.png | 无 |
| 16 | S12 下篇第1场 四大社团 | T1 小鹿 | 15s | xiaolu.png / 2-1-1 ～ 2-1-6 | 小鹿 |
| 17 | S13 下篇第2场 女生节 | T1 小鹿 | 9s | xiaolu.png / 2-2-1 ～ 2-2-4 | 小鹿 |
| 18 | S14 下篇第3场 春秋徒步 | T1 小鹿 | 7s | xiaolu.png / 2-3-1 / 2-3-2 | 小鹿 |
| 19 | S15 下篇第4场 家庭日 | T1 小鹿 | 9s | xiaolu.png / 2-4-1 ～ 2-4-5 | 小鹿 |
| 20 | S16 下篇第5场 儿童节 | T1 小鹿 | 8s | xiaolu.png / 2-5-1 ～ 2-5-4 | 小鹿 |
| 21 | S17 下篇第6场 团队自助 | T1 小鹿 | 9s | xiaolu.png / 2-6-1 ～ 2-6-3 | 小鹿 |
| 22 | S18 下篇第7场 厨王争霸 | T1 小鹿 | 10s | xiaolu.png / 2-7-1 ～ 2-7-5 | 小鹿 |
| 23 | S19 下篇第8场 健步行 | T1 小鹿 | 8s | xiaolu.png / 2-8-1 ～ 2-8-4 | 小鹿 |
| 24 | S20 下篇第9场 骑行 | T1 小鹿 | 10s | xiaolu.png / 2-9-1 ～ 2-9-6 | 小鹿 |
| 25 | S21 片尾第1幕 趣味运动会 | T0 | 13s | jiaojiao.jpg / xiaolu.png / main-visual.jpg | 姣姣、小鹿、合诵 |
| 26 | S22 片尾第2幕 领导寄语 | T3 | 8s | jiaojiao.jpg / xiaolu.png / chen-zong / song-zong / li-zong / du-zong / liu-zong / wang-zong | 六位领导齐声 |
| 27 | S23 片尾第3幕 落版 | T4 | 8s | jiaojiao.jpg / xiaolu.png | 无 |

合计 27 段，291 秒 ≈ 4 分 51 秒。

---

## 2. 分段提示词

### Seg 01 ｜ S00 片头·双人开场 ｜ 15s ｜ T0

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = xiaolu.png
- 模型生成文字：主题字幕「2026年度个金部/消保部/数经中心工会活动回顾」（0–2 秒淡入，顶部居中）；本场无水印 ｜ 后期叠加：底部台词字幕
- 转场：结尾全屏光扫 0.8 秒（剪辑完成），光扫期间小鹿淡出

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 2> is the cartoon host 小鹿 in <Picture 2> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.

summary:
[reference generation] The target video is a 15-second single-shot opening on a bright blue tech-style background. <Subject 1> fades in at the lower-left corner and <Subject 2> at the lower-right corner, each waving to the viewer, while soft light particles gather toward a clean, empty center. The two hosts take turns greeting the audience and finish with one line spoken together.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 2>; only the entrance fade, waving hand, and lip movement are added.

detailed_description:
The target video uses a clean, bright corporate-event visual style with a blue color scheme, soft cinematic lighting, and two cartoon hosts composited over an abstract background. The only on-screen text is the theme title described below; no watermark and no dialogue subtitles appear anywhere in the frame.
[Shot 1] The camera holds a static shot. The only on-screen text is a 36 px white theme title in clean, bold Chinese sans-serif, centered in the top band and reading "2026年度个金部/消保部/数经中心工会活动回顾"; it fades in smoothly between 00:00.000 and 00:02.000, then stays sharp and completely still until the end. The background is a smooth gradient from light blue at the edges toward deep blue (#1E5EFF) in the middle, with thin light ribbons flowing gently across it and soft white and pale-blue light particles drifting slowly from the edges toward the center; the central area of the frame stays large, clean, and uncluttered. <Subject 1>, the cartoon host 姣姣, fades in over the first 0.8 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and waves at the viewer with one hand. <Subject 2>, the cartoon host 小鹿, fades in over the same interval in the lower-right corner, occupying roughly the right 20% of the width and the lower 45% of the height, and also waves. Neither host changes position for the rest of the shot. From about 00:01.500, <Subject 1> lowers her hand, looks at the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace (S1): <d>[Chinese] 哈喽，大家好，我是姣姣！</d> At about 00:04.000, <Subject 2> speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace (S2): <d>[Chinese] 大家好，我是小鹿！</d> At about 00:06.300, <Subject 1> (S1) continues in the same warm voice, <d>[Chinese] 这一年，工会为大家准备了丰富多彩的活动——</d> At about 00:10.800, <Subject 1> and <Subject 2> glance toward each other, then turn back to the viewer and speak the last line together in unison (S1,S2): <d>[Chinese] 让我们一起重温这段美好时光吧！</d> From about 00:14.000 to the end, both close their mouths, smile, and keep waving gently while the light particles continue to drift.

overall_soundscape:
A faint airy shimmer accompanies the drifting light particles, with a soft swell as the two hosts fade in. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voices from start to finish.
```

### Seg 02 ｜ S01 上篇·第1场 "安全知识竞赛"活动（前半） ｜ 9s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = 1-1-1.jpg
- 模型生成文字：字幕条「活动时间：8月5日—8月14日 ｜ 参与人数：288人 ｜ 覆盖率：99.3%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first activity photo (1-1-1.jpg) of the 安全知识竞赛 scene, displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 9-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and delivers one introduction line, while the central panel shows <Picture 2> as a static still with a slow push-in over a blurred, blue-tinted copy of the same photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:09.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with a still activity photo. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame; over the full duration the photo inside the panel slowly scales up from 100% to 106%, while its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：8月5日—8月14日 ｜ 参与人数：288人 ｜ 覆盖率：99.3%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 首先，由我带大家回顾行员/派遣员工的九场部门工会活动及总行机关工会系列活动！</d> After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 03 ｜ S01 上篇·第1场 "安全知识竞赛"活动（后半） ｜ 11s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = 1-1-2.jpg
- 模型生成文字：字幕条「活动时间：8月5日—8月14日 ｜ 参与人数：288人 ｜ 覆盖率：99.3%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成
- 转场：叠化 0.5s（剪辑完成）

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the second activity photo (1-1-2.jpg) of the 安全知识竞赛 scene, displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 11-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the first activity, while the central panel shows <Picture 2> as a static still with a slow push-in over a blurred, blue-tinted copy of the same photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:11.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with a still activity photo. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame; over the full duration the photo inside the panel slowly scales up from 100% to 106%, while its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：8月5日—8月14日 ｜ 参与人数：288人 ｜ 覆盖率：99.3%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 第一场"安全知识竞赛"，大家线上答题筑牢安全意识，288名小伙伴参与，覆盖率99.3%！</d> After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 04 ｜ S02 上篇·第2场 "AI科技知识竞赛"活动 ｜ 12s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = 1-2-1.jpg ｜ Picture 3 = 1-2-2.jpg
- 模型生成文字：字幕条「活动时间：8月5日—8月14日 ｜ 参与人数：287人 ｜ 覆盖率：98.9%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first activity photo (1-2-1.jpg) of the AI科技知识竞赛 scene, displayed unchanged as a static still inside the central panel.
<Picture 3> is the second activity photo (1-2-2.jpg) of the AI科技知识竞赛 scene, displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 12-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the AI quiz activity, while the central panel shows <Picture 2> and then <Picture 3> as a two-photo slideshow with a slow push-in over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:06.000–00:12.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：8月5日—8月14日 ｜ 参与人数：287人 ｜ 覆盖率：98.9%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 同期开启的"AI科技知识竞赛"，边答题边学AI新知识，287名小伙伴参与，覆盖率98.9%！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:06.000, the panel content crossfades over about 0.4 seconds to <Picture 3>, which is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at the same moment. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at the photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 05 ｜ S03 上篇·第3场 助力文旅大戏推广宣传活动 ｜ 15s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = 1-3-1.jpg ｜ Picture 3 = 1-3-2.jpg ｜ Picture 4 = 1-3-3.jpg ｜ Picture 5 = 1-3-4.jpg
- 模型生成文字：字幕条「活动时间：8月14日—8月31日 ｜ 参与人数：263人 ｜ 覆盖率：90.6%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 文旅活动海报 (1-3-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 文旅活动海报 (1-3-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 文旅活动海报 (1-3-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 文旅活动海报 (1-3-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 15-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the culture-and-tourism promotion activity, while the central panel cycles through <Picture 2>, <Picture 3>, <Picture 4>, and <Picture 5> as a slow four-poster slideshow over a blurred, blue-tinted copy of the current poster.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.750): fully_preserved - the poster is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.750–00:07.500): fully_preserved - the poster is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:07.500–00:11.250): fully_preserved - the poster is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:11.250–00:15.000): fully_preserved - the poster is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity posters. Apart from the text already inside the posters themselves and the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the poster currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：8月14日—8月31日 ｜ 参与人数：263人 ｜ 覆盖率：90.6%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 8月14号到31号，大家化身"文旅推荐官"，把研学营、云南之旅、青岛站好礼等活动转发朋友圈，263名小伙伴参与，覆盖率90.6%！</d> While she speaks, the poster inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the poster, and no added elements. At 00:03.750, 00:07.500, and 00:11.250, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each poster is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new poster at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each poster change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 06 ｜ S04 上篇·第4场 中秋阖家团圆快乐分享活动 ｜ 15s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 7 = 1-4-1.jpg ～ 1-4-6.jpg
- 模型生成文字：字幕条「活动时间：9月24日—9月30日 ｜ 参与人数：310人 ｜ 覆盖率：100%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 中秋主题 photo (1-4-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 中秋主题 photo (1-4-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 中秋主题 photo (1-4-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 中秋主题 photo (1-4-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 中秋主题 photo (1-4-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 7> is the sixth 中秋主题 photo (1-4-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 15-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the Mid-Autumn sharing activity, while the central panel cycles through <Picture 2> to <Picture 7> as a six-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.500–00:05.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:05.000–00:07.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:07.500–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:10.000–00:12.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 7> ([Shot 1], 00:12.500–00:15.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：9月24日—9月30日 ｜ 参与人数：310人 ｜ 覆盖率：100%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 9月24号到30号，"中秋阖家团圆快乐分享活动"温暖上线，大家用镜头记录团圆赏月的美好瞬间，310名小伙伴参与，覆盖率100%！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.500, 00:05.000, 00:07.500, 00:10.000, and 00:12.500, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, <Picture 6>, and <Picture 7>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 07 ｜ S05 上篇·第5场 国庆爱我中华主题摄影活动 ｜ 15s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 7 = 1-5-1.jpg ～ 1-5-6.jpg
- 模型生成文字：字幕条「活动时间：10月1日—10月10日 ｜ 参与人数：310人 ｜ 覆盖率：100%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 国庆主题 photo (1-5-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 国庆主题 photo (1-5-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 国庆主题 photo (1-5-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 国庆主题 photo (1-5-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 国庆主题 photo (1-5-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 7> is the sixth 国庆主题 photo (1-5-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 15-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the National Day photography activity, while the central panel cycles through <Picture 2> to <Picture 7> as a six-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.500–00:05.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:05.000–00:07.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:07.500–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:10.000–00:12.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 7> ([Shot 1], 00:12.500–00:15.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：10月1日—10月10日 ｜ 参与人数：310人 ｜ 覆盖率：100%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 10月1号到10号，"国庆爱我中华主题摄影活动"火热开展，国旗合影、出游打卡，大家用照片表白祖国，310名小伙伴参与，覆盖率100%！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.500, 00:05.000, 00:07.500, 00:10.000, and 00:12.500, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, <Picture 6>, and <Picture 7>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 08 ｜ S06 上篇·第6场 羽毛球活动 ｜ 12s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 5 = 1-6-1.jpg ～ 1-6-4.jpg
- 模型生成文字：字幕条「活动时间：10月—12月 ｜ 举行场次：24场」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first badminton activity photo (1-6-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second badminton activity photo (1-6-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third badminton activity photo (1-6-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth badminton activity photo (1-6-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 12-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the badminton activity, while the central panel cycles through <Picture 2> to <Picture 5> as a four-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:06.000–00:09.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:09.000–00:12.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：10月—12月 ｜ 举行场次：24场". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 10月到12月，羽毛球活动火热开打，24场比赛轮番上演，大家挥拍切磋、以球会友，越打越有活力！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.000, 00:06.000, and 00:09.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 09 ｜ S07 上篇·第7场 安全逃生技能提升活动 ｜ 14s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 5 = 1-7-1.jpg ～ 1-7-4.jpg
- 模型生成文字：字幕条「活动时间：10月23日 ｜ 参与人数：147人 ｜ 覆盖率：100%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 安全逃生演练 photo (1-7-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 安全逃生演练 photo (1-7-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 安全逃生演练 photo (1-7-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 安全逃生演练 photo (1-7-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 14-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the escape-skills training activity, while the central panel cycles through <Picture 2> to <Picture 5> as a four-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.500–00:07.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:07.000–00:10.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:10.500–00:14.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：10月23日 ｜ 参与人数：147人 ｜ 覆盖率：100%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 10月23号的安全逃生技能提升活动，让大家把救命本领练在平时，147名小伙伴参与，实现防毒面具部门员工全覆盖。</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.500, 00:07.000, and 00:10.500, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 10 ｜ S08 上篇·第8场 高科技企业交流活动（前半） ｜ 8s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 4 = 1-8-1.jpg ～ 1-8-3.jpg
- 模型生成文字：字幕条「活动时间：11月13日 ｜ 参与人数：308人 ｜ 覆盖率：99.6%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first visit photo (1-8-1.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.
<Picture 3> is the second visit photo (1-8-2.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.
<Picture 4> is the third visit photo (1-8-3.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 8-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and introduces the visit to the Huawei R&D center, while the central panel cycles through <Picture 2> to <Picture 4> as a three-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.650): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.650–00:05.300): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:05.300–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：11月13日 ｜ 参与人数：308人 ｜ 覆盖率：99.6%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 11月13号，部门工会组织大家走进华为练秋湖研发中心交流。</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.650 and 00:05.300, the panel content crossfades over about 0.4 seconds in turn to <Picture 3> and <Picture 4>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth and keeps a gentle smile until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 11 ｜ S08 上篇·第8场 高科技企业交流活动（后半） ｜ 12s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 4 = 1-8-4.jpg ～ 1-8-6.jpg
- 模型生成文字：字幕条「活动时间：11月13日 ｜ 参与人数：308人 ｜ 覆盖率：99.6%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成
- 转场：叠化 0.5s（剪辑完成）

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the fourth visit photo (1-8-4.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.
<Picture 3> is the fifth visit photo (1-8-5.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.
<Picture 4> is the sixth visit photo (1-8-6.jpg) of the 华为研发中心交流活动, displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 12-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and continues describing the Huawei R&D center visit, while the central panel cycles through <Picture 2> to <Picture 4> as a three-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:04.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:04.000–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:08.000–00:12.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：11月13日 ｜ 参与人数：308人 ｜ 覆盖率：99.6%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 小伙伴们还提交了运用AI推进零售业务的思考文稿，308名小伙伴参与，覆盖率99.6%！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:04.000 and 00:08.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3> and <Picture 4>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 12 ｜ S09 上篇·第9场 "迈步强身，共赴新程"健步走活动 ｜ 12s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 7 = 1-9-1.jpg ～ 1-9-6.jpg
- 模型生成文字：字幕条「活动时间：11月20日—11月25日 ｜ 参与人数：313人 ｜ 覆盖率：100%」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 健步走活动 photo (1-9-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 健步走活动 photo (1-9-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 健步走活动 photo (1-9-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 健步走活动 photo (1-9-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 健步走活动 photo (1-9-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 7> is the sixth 健步走活动 photo (1-9-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 12-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the walking activity, while the central panel cycles through <Picture 2> to <Picture 7> as a six-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.000–00:04.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:04.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:06.000–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:08.000–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 7> ([Shot 1], 00:10.000–00:12.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：11月20日—11月25日 ｜ 参与人数：313人 ｜ 覆盖率：100%". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 11月20号到25号的健步走活动，3000步打卡，313名小伙伴全员参与，一起迈步强身，共赴新程！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.000, 00:04.000, 00:06.000, 00:08.000, and 00:10.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, <Picture 6>, and <Picture 7>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 13 ｜ S10 上篇·第10场 总行机关工会活动（前半） ｜ 11s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 4 = 1-10-1.jpg ～ 1-10-3.jpg
- 模型生成文字：字幕条「活动时间：全年 ｜ 主办：总行机关工会」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 总行机关工会系列活动 photo (1-10-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 总行机关工会系列活动 photo (1-10-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 总行机关工会系列活动 photo (1-10-3.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 11-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the head-office union's points-gift activities, while the central panel cycles through <Picture 2> to <Picture 4> as a three-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.650): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.650–00:07.300): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:07.300–00:11.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：全年 ｜ 主办：总行机关工会". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 今年总行机关工会还开展了春节、妇女节、生日、健康管理季系列等送积分活动，合计约5100积分。</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.650 and 00:07.300, the panel content crossfades over about 0.4 seconds in turn to <Picture 3> and <Picture 4>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth and keeps a gentle smile until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 14 ｜ S10 上篇·第10场 总行机关工会活动（后半） ｜ 11s ｜ T1 姣姣

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 ～ 4 = 1-10-4.jpg ～ 1-10-6.jpg
- 模型生成文字：字幕条「活动时间：全年 ｜ 主办：总行机关工会」；左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成
- 转场：叠化 0.5s → 篇章转场（剪辑完成）

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the fourth 总行机关工会系列活动 photo (1-10-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the fifth 总行机关工会系列活动 photo (1-10-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the sixth 总行机关工会系列活动 photo (1-10-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 11-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the head-office union's year-round activities, while the central panel cycles through <Picture 2> to <Picture 4> as a three-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.650): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.650–00:07.300): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:07.300–00:11.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：全年 ｜ 主办：总行机关工会". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small friendly wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace with clear articulation (S1): <d>[Chinese] 并组织了乡村振兴、观赛观剧、八段锦、书法大赛、电竞大赛、员工心理关爱等线上线下活动，精彩贯穿全年！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.650 and 00:07.300, the panel content crossfades over about 0.4 seconds in turn to <Picture 3> and <Picture 4>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a gentle smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 15 ｜ S11 下篇·篇章转场 姣姣→小鹿 交棒 ｜ 5s ｜ T0

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = xiaolu.png
- 模型生成文字：左上角水印「个金部/消保部/数经中心行员/派遣员工工会活动回顾」在 00:02.500 切换为「个金部/消保部/数经中心市场化员工工会活动回顾」；无标题
- 说明：原稿 4 秒低于单段下限，延长为 5 秒；无台词，仅音乐。全屏光扫已写进本段画面（作为遮蔽角色换位的手段），剪辑时不必再叠加。

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 2> is the cartoon host 小鹿 in <Picture 2> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.

summary:
[reference generation] The target video is a 5-second single-shot host handoff on a soft blue background. <Subject 1> waves goodbye from the lower-left corner while <Subject 2> fades in at the lower-right corner; a full-screen sweep of light passes across the frame, after which only <Subject 2> remains, now standing in the lower-left corner.

retention_analysis:
<Subject 1> (appears in [Shot 1], 00:00.000–00:02.500): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the waving hand and the fade-out are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 2>; only the fade-in, the change of corner during the light sweep, and the waving hand are added.

detailed_description:
The target video uses a clean, bright corporate-event visual style with a blue color scheme and soft lighting, with two cartoon hosts composited over an abstract background. The only on-screen text is the top-left watermark described below; no dialogue subtitles appear anywhere in the frame.
[Shot 1] The camera holds a static shot. A 24 px watermark in clean Chinese sans-serif at about 70% opacity sits in the top-left corner from the first frame, reading "个金部/消保部/数经中心行员/派遣员工工会活动回顾"; at 00:02.500, as the light sweep passes, it changes to read "个金部/消保部/数经中心市场化员工工会活动回顾" and then stays sharp and still until the end. The background is a smooth gradient from light blue at the edges toward deep blue (#1E5EFF) in the middle, with a few pale-blue and white light specks drifting slowly across the frame at about 25% opacity; the central area of the frame stays clean and uncluttered. From the first frame, <Subject 1>, the cartoon host 姣姣, stands in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, waving slowly at the viewer in farewell. <Subject 2>, the cartoon host 小鹿, fades in over the first 1.5 seconds in the lower-right corner, occupying roughly the right 20% of the width and the lower 45% of the height, and waves gently. Both keep their mouths closed and neither speaks. At 00:01.500, a broad soft band of white light sweeps across the whole frame from left to right over about 1 second, briefly brightening everything it passes. While the light covers the frame, <Subject 1> fades out completely and <Subject 2> disappears from the lower-right corner. By 00:02.500, the light has passed, the frame returns to its normal brightness, <Subject 1> is gone, and <Subject 2> now stands in the lower-left corner, in the same size as before, smiling and waving gently at the viewer until the video ends.

overall_soundscape:
A faint airy shimmer accompanies the drifting light specks, with a soft swelling whoosh during the light sweep. No voices or other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing without any voice underneath from start to finish.
```

### Seg 16 ｜ S12 下篇·第1场 全年常设·四大社团 ｜ 15s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 7 = 2-1-1.jpg ～ 2-1-6.jpg
- 模型生成文字：字幕条「活动时间：全年每周 ｜ 组织人：王薇（手工）、山鸿（咖啡拉花）、蔡文彬（游泳）、王文秀（瑜伽）」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 四大社团 activity photo (2-1-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 四大社团 activity photo (2-1-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 四大社团 activity photo (2-1-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 四大社团 activity photo (2-1-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 四大社团 activity photo (2-1-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 7> is the sixth 四大社团 activity photo (2-1-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 15-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and introduces the four year-round clubs, while the central panel cycles through <Picture 2> to <Picture 7> as a six-photo slideshow with soft crossfades over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.500–00:05.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:05.000–00:07.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:07.500–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:10.000–00:12.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 7> ([Shot 1], 00:12.500–00:15.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：全年每周 ｜ 组织人：王薇（手工）、山鸿（咖啡拉花）、蔡文彬（游泳）、王文秀（瑜伽）". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 接下来我与大家一起回顾一下市场化员工的精彩活动！首先是贯穿全年的四大社团：手工、咖啡拉花、游泳和瑜伽，每周活动不断线，总有一款适合你！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.500, 00:05.000, 00:07.500, 00:10.000, and 00:12.500, the panel content crossfades softly over about 0.5 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, <Picture 6>, and <Picture 7>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 17 ｜ S13 下篇·第2场 "三八"女生节关爱活动 ｜ 9s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 5 = 2-2-1.jpg ～ 2-2-4.jpg
- 模型生成文字：字幕条「活动时间：3月8日 ｜ 组织人：沈佩红」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 女生节活动现场 photo (2-2-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 女生节活动现场 photo (2-2-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 女生节活动现场 photo (2-2-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 女生节活动现场 photo (2-2-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 9-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the Women's Day care activity, while the central panel cycles through <Picture 2> to <Picture 5> as a four-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.250): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.250–00:04.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:04.500–00:06.750): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:06.750–00:09.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：3月8日 ｜ 组织人：沈佩红". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 3月8日女生节，工会为女小伙伴们送上暖心关爱，让美丽与快乐一路相伴！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.250, 00:04.500, and 00:06.750, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 18 ｜ S14 下篇·第3场 春、秋徒步活动 ｜ 7s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 = 2-3-1.jpg ｜ Picture 3 = 2-3-2.jpg
- 模型生成文字：字幕条「活动时间：3月28日（春）、9月12日（秋） ｜ 组织人：范庆彬（春）、庄海琪（秋）」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 春秋徒步活动 photo (2-3-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 春秋徒步活动 photo (2-3-2.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 7-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the spring and autumn hiking activities, while the central panel shows <Picture 2> and then <Picture 3> as a two-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.500): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.500–00:07.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：3月28日（春）、9月12日（秋） ｜ 组织人：范庆彬（春）、庄海琪（秋）". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 春、秋徒步活动，大家用脚步丈量四季，在山水之间放飞心情！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.500, the panel content crossfades over about 0.4 seconds to <Picture 3>, shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at the same moment. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at the photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 19 ｜ S15 下篇·第4场 家庭日活动 ｜ 9s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 6 = 2-4-1.jpg ～ 2-4-5.jpg
- 模型生成文字：字幕条「活动时间：5月30日 ｜ 组织人：韩晶晶」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 家庭日活动 photo (2-4-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 家庭日活动 photo (2-4-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 家庭日活动 photo (2-4-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 家庭日活动 photo (2-4-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 家庭日活动 photo (2-4-5.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 9-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the Family Day activity, while the central panel cycles through <Picture 2> to <Picture 6> as a five-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:01.800): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:01.800–00:03.600): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:03.600–00:05.400): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:05.400–00:07.200): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:07.200–00:09.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：5月30日 ｜ 组织人：韩晶晶". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 5月30日家庭日，小伙伴们带着家人欢聚一堂，欢声笑语里满是幸福的味道！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:01.800, 00:03.600, 00:05.400, and 00:07.200, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, and <Picture 6>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 20 ｜ S16 下篇·第5场 儿童节活动 ｜ 8s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 5 = 2-5-1.jpg ～ 2-5-4.jpg
- 模型生成文字：字幕条「活动时间：6月1日 ｜ 组织人：张婷」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 儿童节亲子活动 photo (2-5-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 儿童节亲子活动 photo (2-5-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 儿童节亲子活动 photo (2-5-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 儿童节亲子活动 photo (2-5-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 8-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the Children's Day activity, while the central panel cycles through <Picture 2> to <Picture 5> as a four-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.000–00:04.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:04.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:06.000–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：6月1日 ｜ 组织人：张婷". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 6月1日儿童节，大朋友小朋友一起过节，童心未泯，快乐加倍！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.000, 00:04.000, and 00:06.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 21 ｜ S17 下篇·第6场 各团队自助活动 ｜ 9s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 4 = 2-6-1.jpg ～ 2-6-3.jpg
- 模型生成文字：字幕条「活动时间：9月—10月 ｜ 组织人：刘芷君」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 各团队自助活动 photo (2-6-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 各团队自助活动 photo (2-6-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 各团队自助活动 photo (2-6-3.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 9-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the team self-organized activities, while the central panel cycles through <Picture 2> to <Picture 4> as a three-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:03.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:03.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:06.000–00:09.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：9月—10月 ｜ 组织人：刘芷君". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 9月到10月，各团队自助活动精彩上演，自己策划、自己参与，玩出花样、聚出默契！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:03.000 and 00:06.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3> and <Picture 4>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 22 ｜ S18 下篇·第7场 厨王争霸 ｜ 10s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 6 = 2-7-1.jpg ～ 2-7-5.jpg
- 模型生成文字：字幕条「活动时间：10月24日 ｜ 组织人：张晓夏」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 厨王争霸 photo (2-7-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 厨王争霸 photo (2-7-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 厨王争霸 photo (2-7-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 厨王争霸 photo (2-7-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 厨王争霸 photo (2-7-5.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 10-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the cooking contest, while the central panel cycles through <Picture 2> to <Picture 6> as a five-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.000–00:04.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:04.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:06.000–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:08.000–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：10月24日 ｜ 组织人：张晓夏". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 10月24日厨王争霸，小伙伴们大显身手，煎炒烹炸样样行，舌尖上的工会欢乐多多！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.000, 00:04.000, 00:06.000, and 00:08.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, and <Picture 6>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 23 ｜ S19 下篇·第8场 健步行活动 ｜ 8s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 5 = 2-8-1.jpg ～ 2-8-4.jpg
- 模型生成文字：字幕条「活动时间：11月19日 ｜ 组织人：王雪萍」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 健步行活动 photo (2-8-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 健步行活动 photo (2-8-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 健步行活动 photo (2-8-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 健步行活动 photo (2-8-4.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is an 8-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the walking event, while the central panel cycles through <Picture 2> to <Picture 5> as a four-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:02.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:02.000–00:04.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:04.000–00:06.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:06.000–00:08.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：11月19日 ｜ 组织人：王雪萍". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 11月19日健步行，大家迈开双腿、走出健康，一路欢歌一路前行！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:02.000, 00:04.000, and 00:06.000, the panel content crossfades over about 0.4 seconds in turn to <Picture 3>, <Picture 4>, and <Picture 5>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 24 ｜ S20 下篇·第9场 骑行活动 ｜ 10s ｜ T1 小鹿

- 参考图上传顺序：Picture 1 = xiaolu.png ｜ Picture 2 ～ 7 = 2-9-1.jpg ～ 2-9-6.jpg
- 模型生成文字：字幕条「活动时间：11月21日 ｜ 组织人：关燕春」；左上角水印「个金部/消保部/数经中心市场化员工工会活动回顾」（整场停留）；台词字幕后期叠加，模型不生成
- 转场：光爆（金色光晕扩散 1 秒）+ BGM-B 渐强推起 → Seg 25（剪辑完成）。小鹿由左下角回到右下角的位移发生在光爆期间，不写入本段

```text
subject_definitions:
<Subject 1> is the cartoon host 小鹿 in <Picture 1> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 2> is the first 骑行活动 photo (2-9-1.jpg), displayed unchanged as a static still inside the central panel.
<Picture 3> is the second 骑行活动 photo (2-9-2.jpg), displayed unchanged as a static still inside the central panel.
<Picture 4> is the third 骑行活动 photo (2-9-3.jpg), displayed unchanged as a static still inside the central panel.
<Picture 5> is the fourth 骑行活动 photo (2-9-4.jpg), displayed unchanged as a static still inside the central panel.
<Picture 6> is the fifth 骑行活动 photo (2-9-5.jpg), displayed unchanged as a static still inside the central panel.
<Picture 7> is the sixth 骑行活动 photo (2-9-6.jpg), displayed unchanged as a static still inside the central panel.

summary:
[reference generation] The target video is a 10-second single-shot presentation layout. <Subject 1> stands in the lower-left corner and describes the cycling activity, while the central panel cycles through <Picture 2> to <Picture 7> as a six-photo slideshow over a blurred, blue-tinted copy of the current photo.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the entrance fade, waving hand, and lip movement are added.
<Picture 2> ([Shot 1], 00:00.000–00:01.650): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 3> ([Shot 1], 00:01.650–00:03.300): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 4> ([Shot 1], 00:03.300–00:05.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 5> ([Shot 1], 00:05.000–00:06.650): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 6> ([Shot 1], 00:06.650–00:08.300): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.
<Picture 7> ([Shot 1], 00:08.300–00:10.000): fully_preserved - the photo is shown unchanged as a static still inside the central panel, with only a slow uniform scale-up.

detailed_description:
The target video is a 16:9 presentation-style layout in a clean, bright corporate-review visual style with a blue color scheme, combining one cartoon host with still activity photos. Apart from the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of the photo currently on display, tinted with a soft blue wash (#1E5EFF at about 15% opacity). In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 2> sharply from the first frame. Pale-blue and white light specks drift slowly across the whole frame at about 25% opacity. On-screen text is rendered in clean, bold Chinese sans-serif, stays sharp and completely still for the whole shot, and consists of exactly two elements: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾"; and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "活动时间：11月21日 ｜ 组织人：关燕春". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 小鹿, fades in within the first 0.4 seconds in the lower-left corner, occupying roughly the left 20% of the width and the lower 45% of the height, and never leaves that spot. She gives a small lively wave during the first second, then lowers her hand, looks toward the viewer, and speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace with clear articulation (S1): <d>[Chinese] 11月21日骑行活动，车轮飞转、御风而行，绿道上留下我们活力满满的身影！</d> While she speaks, the photo inside the panel slowly scales up from 100% toward 106%, and its content stays completely still and unchanged, with no distortion, no motion inside the photo, and no added elements. At 00:01.650, 00:03.300, 00:05.000, 00:06.650, and 00:08.300, the panel content crossfades over about 0.35 seconds in turn to <Picture 3>, <Picture 4>, <Picture 5>, <Picture 6>, and <Picture 7>; each photo is shown as a completely static still with the same slow scale-up, and the blurred background changes to a blurred copy of the new photo at each switch. After the last word, she closes her mouth, keeps a bright smile, and gives a small wave until the video ends.

overall_soundscape:
A quiet, soft room tone runs throughout, with a faint airy shimmer as the light specks drift and a soft whoosh at each photo change. No other physical sounds.

non_diegetic_music:
A light, upbeat instrumental at about 110 BPM with plucked synth tones, soft hand claps, and a bright marimba-like melody, playing at low volume under the voice from start to finish.
```

### Seg 25 ｜ S21 片尾·第1幕 双人同框·趣味运动会 ｜ 13s ｜ T0

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = xiaolu.png ｜ Picture 3 = main-visual.jpg
- 模型生成文字：顶部居中字幕条「数智赋能个金 运动凝聚人心」；左上角水印沿用下篇；台词字幕后期叠加，模型不生成
- 转场：叠化 0.8s → 领导寄语（剪辑完成）

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 2> is the cartoon host 小鹿 in <Picture 2> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Picture 3> is the 趣味运动会主视觉 (main-visual.jpg), displayed unchanged as the main image in the central panel with only a very slow push-in and a gentle breathing scale.

summary:
[reference generation] The target video is a 13-second single-shot two-host layout. <Subject 1> stands in the lower-left corner and <Subject 2> in the lower-right corner, both facing the viewer over a central panel that shows <Picture 3> with a very slow push-in. The hosts take turns speaking and finish with one line spoken together, then keep waving.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the waving hand and lip movement are added.
<Subject 2> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 2>; only the waving hand and lip movement are added.
<Picture 3> ([Shot 1], 00:00.000–00:13.000): fully_preserved - the key visual is shown unchanged in the central panel, with only a very slow scale from 100% to 104% and no distortion or added elements.

detailed_description:
The target video uses a clean, bright corporate-event visual style with a blue color scheme, soft cinematic lighting, and two cartoon hosts composited on both sides of a central key visual. Apart from the text already inside the key visual itself and the watermark and subtitle bar described below, no text appears anywhere in the frame, and no dialogue subtitles are shown.
[Shot 1] The camera holds a static shot. The full-frame background is a heavily blurred, slightly enlarged copy of <Picture 3>, tinted with a soft blue wash (#1E5EFF at about 15% opacity), with pale-blue and white light specks drifting slowly across the whole frame at about 25% opacity. In the center, between roughly 15% and 85% of the frame height and spanning the middle 60% of its width, a rounded-corner panel with a 16 px radius and a soft drop shadow shows <Picture 3>, the 趣味运动会 key visual, sharply from the first frame; over the full duration the key visual inside the panel very slowly scales up from 100% to 104% with a gentle breathing rhythm, and its content stays completely still and unchanged, with no distortion, no motion inside the image, and no added elements. On-screen text is rendered in clean, bold Chinese sans-serif and stays sharp and still for the whole shot: a 24 px watermark at about 70% opacity in the top-left corner reading "个金部/消保部/数经中心市场化员工工会活动回顾", and a 28 px line of deep-blue text on a light-blue (#E8F1FF) rounded bar centered in the top band reading "数智赋能个金 运动凝聚人心". No other text appears. The bottom 14% of the frame stays clean and empty, with no dialogue subtitles. <Subject 1>, the cartoon host 姣姣, stands in the lower-left corner from the first frame, occupying roughly the left 20% of the width and the lower 45% of the height. <Subject 2>, the cartoon host 小鹿, stands in the lower-right corner from the first frame, occupying roughly the right 20% of the width and the lower 45% of the height. Neither host changes position for the rest of the shot. From about 00:00.400, <Subject 1> looks at the viewer and speaks with natural lip sync in a warm, friendly female voice at a relaxed, moderate pace (S1): <d>[Chinese] 重温完这一年的美好时光，今天，我们相聚在这里——</d> At about 00:04.900, <Subject 2> speaks with natural lip sync in a lively, light female voice with a bright, cheerful tone at an easy, moderate pace (S2): <d>[Chinese] 一起参加趣味运动会！</d> At about 00:07.300, <Subject 1> and <Subject 2> turn slightly toward the viewer and speak together in unison (S1,S2): <d>[Chinese] 数智赋能个金，运动凝聚人心！</d> From about 00:10.000 to the end, both close their mouths, smile, and wave gently at the viewer while the key visual keeps its slow breathing push-in.

overall_soundscape:
A faint airy shimmer accompanies the drifting light specks. No other physical sounds.

non_diegetic_music:
A soaring orchestral-electronic cue with brass, strings, and a steady rising percussion pulse, entering with a short crescendo and then holding at a moderate volume under the voices.

```

### Seg 26 ｜ S22 片尾·第2幕 领导寄语 ｜ 8s ｜ T3

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = xiaolu.png ｜ Picture 3 = chen-zong.jpg ｜ Picture 4 = song-zong.jpg ｜ Picture 5 = li-zong.jpg ｜ Picture 6 = du-zong.jpg ｜ Picture 7 = liu-zong.jpg ｜ Picture 8 = wang-zong.jpg
- 模型生成文字：无
- 说明：六位领导按「陈总、宋总、李总、杜总、刘总、王总」从左到右排列；不做口型同步，只挥手；齐声台词由多人齐声合成
- 转场：领导形象淡出 0.8s → 落版（剪辑完成）

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 2> is the cartoon host 小鹿 in <Picture 2> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 3> is the cartoon leader figure 陈总 in <Picture 3> (chen-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 4> is the cartoon leader figure 宋总 in <Picture 4> (song-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 5> is the cartoon leader figure 李总 in <Picture 5> (li-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 6> is the cartoon leader figure 杜总 in <Picture 6> (du-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 7> is the cartoon leader figure 刘总 in <Picture 7> (liu-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 8> is the cartoon leader figure 王总 in <Picture 8> (wang-zong.jpg). Keep the figure's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.

summary:
[reference generation] The target video is an 8-second single-shot group greeting on a deep-blue and gold background. Six cartoon leader figures, <Subject 3> to <Subject 8>, slide in one after another and stand side by side in the center, waving, while <Subject 1> and <Subject 2> stay in the two lower corners. The six figures speak one short line together in unison without lip movement.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the waving hand is added.
<Subject 2> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 2>; only the waving hand is added.
<Subject 3> (appears in [Shot 1]): fully_preserved - 陈总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 3>; only the slide-in and the waving hand are added.
<Subject 4> (appears in [Shot 1]): fully_preserved - 宋总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 4>; only the slide-in and the waving hand are added.
<Subject 5> (appears in [Shot 1]): fully_preserved - 李总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 5>; only the slide-in and the waving hand are added.
<Subject 6> (appears in [Shot 1]): fully_preserved - 杜总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 6>; only the slide-in and the waving hand are added.
<Subject 7> (appears in [Shot 1]): fully_preserved - 刘总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 7>; only the slide-in and the waving hand are added.
<Subject 8> (appears in [Shot 1]): fully_preserved - 王总's appearance, proportions, outfit, and line style are kept exactly as in <Picture 8>; only the slide-in and the waving hand are added.

detailed_description:
The target video uses a clean, bright corporate-event visual style with a deep-blue and gold color scheme, soft cinematic lighting, and cartoon figures composited over an abstract background. No text or dialogue subtitles appear anywhere in the frame.
[Shot 1] The camera holds a static shot. The background is a deep-blue gradient with golden and blue light beams rising slowly from the bottom edge, fine golden particles floating gently upward, and a wide soft halo spreading out from the center; the light moves slowly and calmly throughout. <Subject 1>, the cartoon host 姣姣, stands in the lower-left corner from the first frame, occupying roughly the left 20% of the width and the lower 45% of the height, smiling with her mouth closed. <Subject 2>, the cartoon host 小鹿, stands in the lower-right corner from the first frame, occupying roughly the right 20% of the width and the lower 45% of the height, also smiling with her mouth closed. Neither host changes position. Between 00:00.000 and 00:01.500, the six cartoon leader figures slide up into the central area one after another from left to right, each arriving about 0.25 seconds after the previous one and settling into a single evenly spaced row between roughly 25% and 80% of the frame height: <Subject 3> (陈总) on the far left, then <Subject 4> (宋总), <Subject 5> (李总), <Subject 6> (杜总), <Subject 7> (刘总), and <Subject 8> (王总) on the far right. All six stand upright with stable bodies and unchanged faces, and each raises one hand in a light, natural wave. At about 00:02.000, the six leader figures speak together in a confident mixed-group chorus in perfect unison at a moderate pace (S1): <d>[Chinese] 一起向未来！</d> while their lips remain completely closed and they keep waving. From about 00:03.500 to the end, the six figures, <Subject 1>, and <Subject 2> continue their gentle waving, the golden particles keep rising, and nobody speaks.

overall_soundscape:
A low, warm airy hum accompanies the rising light beams and floating particles. No voices other than the chorus and no other physical sounds.

non_diegetic_music:
A soaring orchestral-electronic cue with brass, strings, and a steady rising percussion pulse, holding at a moderate volume under the chorus and swelling slightly toward the end.

```

### Seg 27 ｜ S23 片尾·第3幕 落版 ｜ 8s ｜ T4

- 参考图上传顺序：Picture 1 = jiaojiao.jpg ｜ Picture 2 = xiaolu.png
- 模型生成文字：片尾字幕「数智赋能个金 运动凝聚人心——2026年度个金部/消保部/数经中心趣味运动会正式开始！」居中，约 1 秒淡入后停留到结尾；落款内容原稿未给出，未写入
- 说明：无台词；画面中部留白给片尾字幕；音乐最后 2 秒渐收

```text
subject_definitions:
<Subject 1> is the cartoon host 姣姣 in <Picture 1> (jiaojiao.jpg). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.
<Subject 2> is the cartoon host 小鹿 in <Picture 2> (xiaolu.png). Keep the character's appearance, proportions, outfit, and line style exactly as in the reference, with no added details.

summary:
[reference generation] The target video is an 8-second single-shot closing layout on a deep-blue and gold background. <Subject 1> stands in the lower-left corner and <Subject 2> in the lower-right corner, both smiling and waving gently, while the central area of the frame stays large, clean, and empty. Nobody speaks.

retention_analysis:
<Subject 1> (appears in [Shot 1]): fully_preserved - 姣姣's appearance, proportions, outfit, and line style are kept exactly as in <Picture 1>; only the waving hand is added.
<Subject 2> (appears in [Shot 1]): fully_preserved - 小鹿's appearance, proportions, outfit, and line style are kept exactly as in <Picture 2>; only the waving hand is added.

detailed_description:
The target video uses a clean, bright corporate-event visual style with a deep-blue and gold color scheme, soft cinematic lighting, and two cartoon hosts composited over an abstract background. The only on-screen text is the closing title described below; no dialogue subtitles appear anywhere in the frame.
[Shot 1] The camera holds a static shot. A large closing title in clean, bold white Chinese sans-serif with a soft golden glow is centered in the clean central area, reading "数智赋能个金 运动凝聚人心——2026年度个金部/消保部/数经中心趣味运动会正式开始！"; it fades in smoothly over the first second and then stays sharp and completely still until the end. The background is a calm deep-blue gradient with a wide, soft golden halo spreading slowly from the center, thin golden light beams rising gently from the bottom edge, and fine golden particles floating upward at a slow, steady pace; the light gradually settles toward the end. The central area, between roughly 15% and 85% of the frame height and spanning the middle 60% of the width, stays completely clean and uncluttered for the whole duration, with no figures or objects inside it. <Subject 1>, the cartoon host 姣姣, stands in the lower-left corner from the first frame, occupying roughly the left 20% of the width and the lower 45% of the height, smiling with her mouth closed and waving gently at the viewer with one hand. <Subject 2>, the cartoon host 小鹿, stands in the lower-right corner from the first frame, occupying roughly the right 20% of the width and the lower 45% of the height, also smiling with her mouth closed and waving gently. Neither host changes position, and both keep waving in a slow, easy rhythm until the video ends.

overall_soundscape:
A low, warm airy hum accompanies the rising light beams and floating particles, gradually thinning out toward the end. No voices or other physical sounds.

non_diegetic_music:
A soaring orchestral-electronic cue with brass, strings, and a steady percussion pulse, holding at a moderate volume and then fading out smoothly over the final two seconds.
```

---

## 3. 相对原稿的调整记录

| # | 调整 | 原因 |
|---|---|---|
| 1 | 语速基准 5 字/秒 → 约 4.5 字/秒，提示词内写明 relaxed / moderate pace | 先生要求语速不要过快 |
| 2 | S01 拆为 Seg 02 + Seg 03（9s + 11s） | 台词 77 字，4.5 字/秒需约 17 秒，超过 15 秒上限；按「首先……系列活动！」／「第一场……99.3%！」的句界拆分，照片 1-1-1 / 1-1-2 各对应一段 |
| 3 | S08 拆为 Seg 10 + Seg 11（8s + 12s） | 台词 70 字，需约 15.6 秒；按「……交流，」／「小伙伴们还提交……」拆分，照片 1-8-1～3 / 1-8-4～6 各对应一段 |
| 4 | S10 拆为 Seg 13 + Seg 14（11s + 11s） | 台词 83 字，需约 18.4 秒；按「……5100积分；」／「并组织了……」拆分，照片 1-10-1～3 / 1-10-4～6 各对应一段 |
| 5 | S11 篇章转场 4s → 5s | 低于单段 5 秒下限；光扫写入段内，用于遮蔽小鹿换位 |
| 6 | S22 领导寄语 7s → 8s | 滑入 1.5s + 齐声 1.5s + 停留 3s 之外留出余量 |
| 7 | 其余场次时长按「台词字数 ÷ 4.5 + 停顿 + 1 秒余量」重算，见分段总表 | 保证语速适中；总时长 273s → 291s（约 4:51） |
| 8 | 拆分处的段尾标点改为句号（Seg 10「交流。」、Seg 13「积分。」） | 拆分后的前半句需要句末标点；台词文字本身未改 |
| 9 | 女生节照片按分镜表的 4 张（2-2-1～2-2-4）编排 | 原稿需求清单提到 6 张，但分镜表只列了 4 张，以分镜表为准 |
| 10 | S20 → S21 之间小鹿从左下角回到右下角、姣姣淡入的位移，不写入生成提示词 | 该位移发生在光爆转场期间，由剪辑完成；Seg 25 开场即为双人就位 |
| 11 | 原稿「数字人不由视频模型产出」「提示词一律写无人物」的边界，在 Ref2VA 方案下改为由模型生成两位卡通主持 | 先生要求把卡通形象放进画面并保持一致 |
| 12 | 原稿「所有文字一律后期叠加」改为：主题字幕、字幕条、左上角水印、片尾字幕交给模型生成；仅底部台词字幕不生成 | 先生要求 |
| 13 | 台词与字幕条内的英文直引号 "…" 改为中文弯引号 “…”（如 “安全知识竞赛”） | 文字本身要放进英文双引号里，避免引号嵌套歧义 |
| 14 | Seg 26（领导寄语）不生成任何文字；Seg 27 只生成片尾字幕正文，不生成落款 | 原稿未给领导寄语段的顶部文字，也未给落款内容 |
| 15 | 去除所有「上篇·第X场 / 下篇·第X场 ...」场次标题作为画面文字（模型生成文字行与 detailed_description 内），各段仅保留字幕条、水印、主题字幕、片尾字幕 | 该文字为分镜脚本的场次编号标题，原剧本未要求作为画面字幕显示 |

## 4. 待确认事项

1. **单段参考图数量**：Seg 06 / 07 / 12 / 16 各 7 张，Seg 26 为 8 张。H3 Ref2VA 单次参考图上限我未证实，若超出上限，需要把对应段的照片减半或再拆段。
2. **真人活动照片是否交给模型**：本稿按「剧本中标注的 xx.jpg 均作为参考图」处理，照片以「居中静态 + 缓慢推近 + 同图虚化背景」的方式呈现，并写明不变形、不新增元素。若先生希望照片仍走剪辑软件 Ken Burns、只让模型生成蓝色背景和主持人，告诉我，我把照片从参考图里去掉并改写布局段落。
3. **背景音乐**：每段独立生成，音乐无法跨段连续。建议生成后统一替换为一条完整 BGM（BGM-A 0:00–约 4:10，BGM-B 约 4:10–结尾），保留模型生成的人声即可。
4. **小鹿音色**：原稿标注待指定，本稿写为 lively, light female voice。
5. **文字样式**：原稿只给了字号与水印透明度。本稿补充了以下样式，若与品牌规范不符请告知：字幕条为浅蓝底（#E8F1FF）深蓝字圆角条；主题字幕白色；片尾字幕白色带金色柔光。
6. **水印范围**：按原稿，上篇水印用于 Seg 02–14，下篇水印用于 Seg 15–24。Seg 25（片尾第1幕）我沿用了下篇水印，Seg 26–27 不放水印；如需调整请告知。

