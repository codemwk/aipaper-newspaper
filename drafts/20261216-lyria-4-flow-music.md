---
title: "AI 콘텐츠: 구글 Lyria 4 — ‘음악계의 나노 바나나’. 콧노래를 악기로 바꾸고, 노래 전체를 다시 만들지 않고 한 소절·한 악기(스템)만 고친다. 멜로디는 그대로 두고 가사만 다른 언어로"
date: 2026-12-16T07:00:00+09:00
category: "AI 콘텐츠"
slug: "lyria-4-flow-music"
summary: "구글 딥마인드가 12/15 음악 모델 Lyria 4를 Google Flow Music, Gemini API·AI Studio, Gemini 앱(Ultra 조기 미리보기), YouTube Dream Track에 풀었다. 핵심은 ‘생성’에서 ‘공동 작업’으로의 전환: 먼저 인트로·벌스·코러스·브리지·BPM·악기·가사를 담은 구조 설계도를 만든 뒤 생성하고(45초~5분), 내 노래·연주·콧노래를 참고 오디오로 올리고, 특정 구간만 인페인팅하거나 스템을 분리·교체하고, 멜로디를 유지한 채 가사를 번역한다. 모든 결과에 SynthID 워터마크. Flow Music은 무료 플랜 포함 전 플랜에서 Lyria 4와 스템 다운로드 제공."
---

## 한줄 요약
AI 음악이 “프롬프트 → 클립 → 마음에 안 들면 처음부터”에서 **“설계도 → 생성 → 부분 수정”**으로 넘어갔다([Google 블로그, 12/15](https://blog.google/innovation-and-ai/models-and-research/google-deepmind/lyria-4/)).

## 무엇이 새로운가
- **먼저 설계도:** 생성 전에 곡 구조(인트로→빌드업→벌스→코러스→브리지→아웃트로), BPM, 악기, 스타일, 가사를 **타임스탬프 붙은 개요**로 짠다. 그래서 들어본 뒤 “2절 코러스만 더 밝게”처럼 대화로 고칠 수 있다. 길이는 45초~5분.
- **내 소리를 넣는다:** 노래·악기 리프·드럼 루프·**콧노래**를 올리면 멜로디·보컬·스타일의 참고로 쓰고, 콧노래를 실제 악기 연주로 바꾼다. (보컬 업로드는 지역별로 제공 여부가 다르다.)
- **부분 수정:** 한 순간만 다시 쓰는 인페인팅, 특정 가사 줄만 교체(멜로디 유지), **스템 분리·교체**(기타만 바꾸기 등).
- **장르·언어 변환:** 멜로디·리듬·가사를 유지한 채 스타일을 바꾸거나 가사를 다른 언어로 번역.
- **분석도 한다:** 기존 트랙을 구간별로 나눠 악기·전환·템포·스타일·가사를 식별.

## 어디서, 얼마에
| 채널 | 상태 |
|---|---|
| Google Flow Music | 12/15 출시. 무료 포함 전 플랜, 스템 다운로드 포함([요금](https://www.flowmusic.app/pricing)) |
| Gemini API · AI Studio | 생성·편집 기능 |
| Gemini 앱 | Google AI Ultra 대상 조기 미리보기(편집 기능은 수개월 내) |
| YouTube Dream Track | 탑재 |
| Gemini for business | API 비공개 미리보기 |
- Flow Music 쪽 요금표: AI Ultra에 포함된 Member 플랜은 월 3만 크레딧(약 6,000곡), 동시 생성 16개.

## 저작권·투명성
- 결과물 전부에 **SynthID** 오디오 워터마크. Gemini 앱이나 SynthID 포털에서 누구나 확인 가능.
- 프롬프트에 아티스트 이름이 있으면 ‘넓은 영감’으로만 해석, 기존 곡과의 유사성 필터 적용.
- 학습 데이터는 “YouTube와 구글이 쓸 권리가 있는 자료”라고만 설명 — 구체 목록은 없다.

## 왜 중요한가
- 영상·이미지에서 먼저 일어난 **‘다시 생성 대신 편집’** 흐름이 음악에도 왔다. 숏폼 BGM을 만들 때 마음에 드는 80%는 살리고 20%만 고치는 게 가능해진다.
- 12/14호 ACE Music v1 Flash·Magenta RealTime 3(오픈)와 비교하면, Lyria 4는 **편집 워크플로와 유통(YouTube)까지 묶은 쪽**이다.

출처: [Google DeepMind — Lyria 4](https://blog.google/innovation-and-ai/models-and-research/google-deepmind/lyria-4/) · [Google Labs — Lyria 4 in Flow Music](https://blog.google/innovation-and-ai/models-and-research/google-labs/introducing-lyria-4/) · [Flow Music 요금](https://www.flowmusic.app/pricing)
