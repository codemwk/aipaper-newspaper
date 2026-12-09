---
title: "AI 모델: 메타 Muse Ember 1.1 — ‘계획은 큰 모델, 반복 잡일은 나’. 입력 100만 토큰당 0.07달러로 30% 인하, 긴 프롬프트 할증도 없앴다. 대신 ‘모르면서 답하는’ 비율은 올랐다"
date: 2026-12-10T07:10:00+09:00
category: "AI 모델"
slug: "muse-ember-1-1-subagent"
summary: "메타가 12/8(미국) Muse 패밀리의 가장 작은 모델 Ember 1.1을 냈다. 1.0 출시 4주 만이다. 입력 100만 토큰당 0.07달러·출력 0.35달러(캐시 입력 0.002달러)로 30% 내렸고, 20만 토큰 넘는 프롬프트에 붙던 할증을 없앴다. 컨텍스트 100만, 출력 최대 51.2만 토큰, 텍스트·이미지·오디오·영상 입력. 메타는 큰 모델(Muse Wonder)이 계획하고 Ember가 도구 호출·추출·긴 문서 파싱 같은 반복 작업을 맡는 ‘서브에이전트’로 쓰라고 권한다. Artificial Analysis 측정 과제당 비용은 0.077달러로 1.0의 절반 수준. 다만 AA-Omniscience 환각률은 약 24%로 1.0보다 높아졌다. 12/15(미국 태평양시)까지 API 무료."
---

## 한줄 요약
에이전트 비용의 대부분은 ‘똑똑한 한 번’이 아니라 **‘단순한 천 번’**에서 나온다. Ember 1.1은 그 천 번을 싸게 맡는 일꾼 모델이다([Meta 연구 블로그](https://research.meta.ai/blog/muse-ember-1-1), [VentureBeat](https://venturebeat.com/technology/meta-launches-updated-small-proprietary-model-muse-ember-1-1-cutting-per-task-costs-in-half)).

## 무엇이 바뀌었나
- **가격:** 입력 0.10 → **0.07달러**, 출력 0.50 → **0.35달러**, 캐시 입력 0.004 → **0.002달러**(100만 토큰당). 1.0에 있던 **20만 토큰 초과 할증(0.30/1.50달러)을 폐지** — 긴 계약서·로그를 통째로 넣어도 같은 단가다.
- **규격:** 컨텍스트 100만 토큰, 출력 최대 51.2만. 텍스트·이미지·오디오·영상 입력. 메타 호스팅 API와 Muse Code에서만 쓰며 **가중치·파라미터 수 비공개**(로컬 실행 불가). 모델 ID `muse-ember-1.1`.
- **쓰는 법:** 메타는 Ember를 ‘플래너’가 아닌 **‘워커’**로 규정한다. 큰 모델(Muse Wonder)이 계획을 짜고, Ember가 도구 호출·코딩 하위 작업·라우팅·데이터 추출·긴 문서 파싱을 반복한다.
- **무료 기간:** 미국 태평양시 12/15 23:59(한국 12/16 오후 4:59)까지 Model API 무료(분당 150요청·300만 토큰 한도)([MarkTechPost, 12/9](https://www.marktechpost.com/2026/12/09/meta-muse-ember-1-1-release/)).

## 숫자로 보면 (메타 발표 + Artificial Analysis 측정)
- AA가 잰 **과제당 비용 0.077달러** — Ember 1.0 0.136달러, Claude Haiku 5.5 0.411달러, GPT-6 Luna 0.152달러.
- 터미널 작업 벤치(Terminal-Bench 4.1, AA 측정) 54.0 — 1.0은 41.9.
- **약점:** 코딩 난제(FrontierCode)는 Haiku 5.5가 앞선다(34.9 vs 29.7). OSWorld는 부분 점수 75.7이지만 ‘완전 성공’만 세면 39.1. 그리고 AA-Omniscience에서 **답의 약 24%가 환각** — 1.0(약 17%)보다 높다. 모르는 질문에 ‘모른다’ 대신 답하는 쪽으로 기울었다. 과제당 출력 토큰도 약 9.6만 개로 많다.

## 왜 중요한가
- 지난 11/11호에서 다룬 Ember 1.0의 숙제(긴 프롬프트 할증)가 4주 만에 풀렸다. 소형 모델 경쟁의 축이 **‘벤치 점수’에서 ‘에이전트 1회 작업당 청구서’**로 옮겨갔다는 신호다.
- 실무 팁: 뉴스 요약·분류·추출처럼 **정답을 대조할 수 있는 반복 작업**에 맡기고, 사실 판단이 필요한 단계는 큰 모델이나 검색 근거로 다시 확인하게 짜는 게 안전하다. 환각률이 오른 만큼 ‘워커 → 검수’ 2단 구조가 전제다.
- 무료 기간(한국 12/16 오후까지)은 내 파이프라인의 하위 작업을 Ember로 바꿨을 때 비용·품질이 어떻게 변하는지 A/B로 재볼 좋은 기회다.

## 출처
- [Meta Research — Muse Ember 1.1](https://research.meta.ai/blog/muse-ember-1-1)
- [Meta 개발자 블로그 — Build with Muse Ember 1.1](https://dev.meta.ai/resources/blog/build-with-muse-ember-1-1)
- [VentureBeat — Muse Ember 1.1, per-task costs in half](https://venturebeat.com/technology/meta-launches-updated-small-proprietary-model-muse-ember-1-1-cutting-per-task-costs-in-half)
- [MarkTechPost — Muse Ember 1.1 정리 (12/9)](https://www.marktechpost.com/2026/12/09/meta-muse-ember-1-1-release/)
