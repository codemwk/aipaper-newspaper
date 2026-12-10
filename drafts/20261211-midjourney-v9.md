---
title: "AI 콘텐츠: Midjourney V9 기본 모델로 — 프롬프트 4배 길게, 긴 문장 글자도 또렷이, ‘--thinking’ 모드와 4K 업스케일러. 대신 HD 한 장에 GPU 2분(이전 1.3분), 편집하면 V8.2 이미지가 된다"
date: 2026-12-11T07:15:00+09:00
category: "AI 콘텐츠"
slug: "midjourney-v9"
summary: "Midjourney가 12/9 V9을 모든 사용자의 기본 버전으로 바꿨다. V8.2보다 최대 4배 긴 프롬프트를 더 충실히 따르고, 긴 문장 텍스트·작은 물체·질감 표현이 좋아졌다. --thinking(또는 이미지 메뉴의 Thinking)으로 생성 단계부터 더 공을 들이는 모드, SD는 4배·HD는 2배로 4096px까지 키우는 4K 업스케일러, 한 방향으로만 반복되는 --tile x/--tile y가 추가됐다. 웹은 입력 중 실시간 미리보기와 공유 폴더로 개편. 비용은 HD 생성 GPU 2분(V8.2 1.3분), 4K 업스케일 2.5분이며 Turbo 미지원. V9 이미지를 편집하면 V8.2 편집 모델 결과가 나온다. API·가중치·벤치마크는 없다."
---

## 한줄 요약
‘분위기는 최고, 글자·지시 이행은 약점’이던 Midjourney가 **긴 프롬프트·텍스트·디테일**을 보강하고 생각하는 모드를 붙였다([Midjourney Version 문서](https://docs.midjourney.com/hc/en-us/articles/32199405667853-Version)).

## 바뀐 것
- **긴 프롬프트:** V8.2 대비 최대 **4배** 길이, 더 문자 그대로 따른다.
- **텍스트·디테일:** 긴 문장도 더 안정적으로 렌더. 작은 물체·질감이 또렷해졌다. 터키어 특수문자 테스트 사례도 공유됐다([AI Primer](https://www.ai-primer.com/creative/stories/midjourney-v9-launch)).
- **Thinking:** 프롬프트 끝에 `--thinking` 또는 이미지 메뉴에서 켬. V8.2에선 완성 이미지에 ‘다시 돌리기’로만 됐는데, V9은 **첫 생성부터** 적용. 여러 인물·레이아웃·문구가 많은 포스터용.
- **4K 업스케일러:** 기존 Subtle·Creative 업스케일러를 대체. SD는 4배, HD는 2배로 **4096px**.
- **한 방향 타일:** `--tile x`, `--tile y` — 가로나 세로로만 반복되는 패턴(띠지·보더용).
- **웹 개편:** 입력하는 동안 프롬프트 바 안에 대략의 미리보기, Explore의 스타일 목록에서 ‘Preview all’로 한 프롬프트를 여러 스타일로 훑어보기, 팀 공유 폴더.
- 기존 개인화 프로필·스타일 코드·무드보드는 V9에서도 호환.

## 비용과 함정
| 항목 | V8.2 | V9 |
|---|---|---|
| HD 이미지(2048px) | GPU 1.3분 | **GPU 2분** |
| 4K 업스케일 | — | GPU 2.5분 |
| Turbo 모드 | 지원 | **미지원** |

- **편집하면 V8.2:** V9 이미지에 편집·Pan·Zoom Out을 쓰면 (업데이트된) V8.2 편집 모델이 처리해 결과는 V8.2 이미지다.
- Thinking의 별도 GPU 비용은 공식 발표가 없다. Basic 요금제(빠른 GPU 200분) 기준 HD는 V8.2 약 153장 → V9 약 100장([OpenTools 계산](https://opentools.ai/news/midjourney-v9-thinking-mode-4k-upscaler-gpu-cost-guide)).
- 과거 구독자(현재 미구독)에게 V9 무료 25장. API·다운로드 가중치·벤치마크는 공개하지 않았다.

## 왜 중요한가
- 하루 전 Nano Banana 3가 ‘레이어 편집’, BFL이 ‘참조 영상’으로 간 사이 Midjourney는 **미감 + 지시 이행**으로 응수했다. 브랜드 키비주얼·포스터처럼 글자가 들어가는 작업에서 다시 후보가 됐다.
- 다만 클라이언트 작업 흐름을 바꾸기 전에 평소 프롬프트 3~4개를 `--v 8.2`와 나란히 돌려 보고, 빠른 GPU 소모를 확인하는 게 순서다.

## 출처
- [Midjourney Docs — Version (V9)](https://docs.midjourney.com/hc/en-us/articles/32199405667853-Version)
- [AI Primer — Midjourney launches V9 (12/9)](https://www.ai-primer.com/creative/stories/midjourney-v9-launch)
- [OpenTools — Midjourney V9 GPU cost guide (12/10)](https://opentools.ai/news/midjourney-v9-thinking-mode-4k-upscaler-gpu-cost-guide)
