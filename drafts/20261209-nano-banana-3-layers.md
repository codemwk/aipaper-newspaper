---
title: "AI 콘텐츠: 구글 Nano Banana 3 — ‘다시 그리기’에서 ‘편집하기’로. 탭 한 번에 물체만 고치고, 평면 이미지를 레이어로 쪼개고, 헥스 코드로 색을 맞추고, 투명 배경·편집 가능한 SVG까지. 값은 2.1과 같은 장당 0.034달러"
date: 2026-12-09T07:05:00+09:00
category: "AI 콘텐츠"
slug: "nano-banana-3-layers"
summary: "구글이 12/8 이미지 모델 Nano Banana 3를 전 세계 출시했다. 탭·낙서·문장으로 물체 하나만 골라 고치고 나머지는 그대로 두며, 평면 이미지를 배경·물체·텍스트 레이어로 분리해 가려진 부분까지 채운다. 헥스 코드 색 지정, 글꼴 이름으로 텍스트 변경, 투명 배경, API·Flow에선 텍스트 편집 가능한 SVG를 낸다. 1K·2K 기본, 4K·8K 업스케일. API 가격은 1K 기준 장당 0.034달러로 2.1과 같다. Adobe·Figma Weave·Comfy·Unreal Engine에 통합, 모든 이미지에 SynthID·C2PA."
---

## 한줄 요약
지금까지 이미지 AI는 “한 군데만 바꿔줘”라고 해도 **그림 전체를 새로 그렸다.** Nano Banana 3는 이걸 디자이너가 일하는 방식 — **선택하고, 레이어로 나누고, 한 조각만 고치는** — 으로 바꿨다([Google 블로그, 12/8](https://blog.google/innovation-and-ai/models-and-research/gemini-models/nano-banana-3/)).

## 무엇이 새로운가
- **물체 하나만 편집:** 탭, 낙서, 문장 묘사로 물체의 픽셀 경계를 잡아 그것만 바꾼다. 나머지 장면은 손대지 않는다.
- **레이어 분리:** 평면 이미지를 배경·물체·텍스트 레이어로 쪼개고, **각 조각 뒤에 가려져 있던 부분까지 채워 넣는다.**
- **색·글꼴 지정:** 물체를 정확한 **헥스 코드**로 다시 칠하고, 텍스트는 **글꼴 이름**으로 바꾼다.
- **투명 배경:** 스티커·아이콘·로고를 투명 배경으로, 기존 사진에서 피사체만 추출.
- **SVG 출력(API·Google Flow):** 텍스트를 벡터 파일 안에서 고쳐 쓰고, 그림자·곡면 라벨·반사가 배경에 맞춰 반응하는 레이어 파일로 받는다.
- **개선:** 여러 턴 편집 일관성, 캐릭터·제품 일관성, 텍스트 렌더링·이미지 속 문구 번역, 1K·2K 기본 + 4K·8K 업스케일, 여러 참고 이미지로 스타일 고정.

## 어디서, 얼마에
- Gemini 앱·검색·Gemini Notebook은 누구나, Docs·Slides·Drive·Google Pics는 AI Pro/Ultra, 개발자는 Gemini API 유료 티어·AI Studio·Antigravity. Adobe·Figma Weave·Comfy·Unreal Engine 등에 통합 시작.
- API 가격은 1K 이미지당 **0.034달러로 Nano Banana 2.1과 동일**([Google Cloud 블로그](https://cloud.google.com/blog/products/ai-machine-learning/announcing-nano-banana-3)). 10/7 본지가 다룬 2.1의 ‘반값’ 가격을 유지한 채 기능만 올린 셈.
- 모든 결과물에 보이지 않는 **SynthID 워터마크와 C2PA 콘텐츠 자격증명**. 일부 제품은 18세 이상.

## 왜 중요한가
- 상품 사진·포스터·SNS 그래픽 작업의 병목은 생성이 아니라 **“거의 다 좋은데 이것만…”** 수정이었다. 물체 단위 편집 + 레이어 + 헥스 색 지정은 브랜드 컬러를 정확히 맞춰야 하는 실무(카페 메뉴판, 굿즈, 패키지)에 바로 닿는다.
- **투명 PNG·레이어 SVG**는 결과물을 Figma·Illustrator로 넘겨 계속 다듬을 수 있다는 뜻. 이미지 AI가 ‘완성본 생성기’에서 **디자인 툴의 입력 부품**으로 자리를 옮기고 있다.
- 단, 일관성·정확도는 구글 자체 주장이다. 기능은 제품마다 다르니(SVG는 API·Flow 한정) 쓰려는 곳에서 먼저 확인할 것.

## 출처
- [Google — Introducing Nano Banana 3 (12/8)](https://blog.google/innovation-and-ai/models-and-research/gemini-models/nano-banana-3/)
- [Google Cloud — Announcing Nano Banana 3](https://cloud.google.com/blog/products/ai-machine-learning/announcing-nano-banana-3)
- [The Independent AI (12/8)](https://theindependentai.com/news/2026-12-08)
