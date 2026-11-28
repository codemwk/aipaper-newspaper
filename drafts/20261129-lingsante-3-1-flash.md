---
title: "AI 모델: 앤트그룹 ‘LingSante-3.1-flash’ — 하루 2천만 건 건강상담 앱 뒤의 의료 모델을 MIT로 공개. 560B 중 25B만 쓰는 MoE, 100만 토큰 문맥"
date: 2026-11-29T07:10:00+09:00
category: "AI 모델"
slug: "lingsante-3-1-flash"
summary: "앤트그룹이 건강 앱 Afu(사용자 1억 5천만, 하루 약 2천만 건 상담) 뒤의 의료 모델군 LingSante를 공개했다. 주력 LingSante-3.1-flash는 총 560B·토큰당 약 25B 활성 MoE, 100만 토큰 문맥, MIT 라이선스. 회사 측정 HealthBench Professional 65.72로 GPT-6 Astra(64.18)·Claude Opus 5.5(61.19)보다 높지만, MedQA-USMLE(94.50 vs 97.33)와 일반 코딩·CLI 에이전트는 약하다. 소형 124B-A5.5B 비전 모델도 함께. 같은 날 얀덱스도 80B-A3B 베이스 모델을 Apache 2.0으로 풀었다."
---

## 한줄 요약
“의료 AI”가 데모가 아니라 **실제 대규모 서비스 엔진째로** 공개됐다. 단, 서버 8대급 GPU가 필요한 무거운 모델이다([MarkTechPost, 11/28](https://www.marktechpost.com/2026/11/28/ant-group-lingsante-3-1-flash-open-source-medical-ai/)).

## 무엇이 나왔나
| 모델 | 크기 | 문맥 | 상태 |
| --- | --- | --- | --- |
| LingSante-3.1-flash | 총 560B / 활성 약 25B (MoE) | 100만 토큰 | MIT, 공개 |
| LingSante-3.1-air-VL | 총 124B / 활성 5.5B, 이미지 입력 | 25.6만 토큰 | MIT, 공개 |
| Pulse(150+ 질환 위험 예측) · MedGuard(안전·윤리 검사) · Live(실시간 영상 상담) | — | — | 미공개, Live는 이미 Afu 안에 |

- 베이스는 앤트의 범용 Ling-3.1-flash. 선형 어텐션(KDA) 63층 + 게이트 MLA 9층(7:1) 구조라 100만 토큰 문맥이 현실적이 됐다고 팀은 설명한다. 보상 데이터는 의사가 주석을 달았고 일치율 99.62%([the-ai.news](https://www.the-ai.news/en/ant-group-ling-sante-open-weight-moe-model/)).
- 돌리려면: 레퍼런스 설정이 **H200 8장 또는 GB300 4장**(SGLang). MXFP4 양자화 버전으로 메모리를 줄일 수 있고, Computrix API로도 쓸 수 있다.

## 성적표 (회사 모델카드 기준)
- **강한 곳:** HealthBench Professional 65.72 — GPT-6 Astra 64.18, Claude Opus 5.5 61.19보다 높다. 새 InclusionMed 종합 지수 45.064로 23개 구성 중 5위, 앞의 4개(Gemini 4 Argon, Claude Opus 5.5, Claude Fable 5.1, GPT-6 Astra)는 모두 비공개 모델 → **공개 모델 중 1위**라는 주장.
- **약한 곳:** 의사 시험형 MedQA-USMLE 94.50(Astra·Argon 97.33), 진단 사례형 InclusionMed-DxFiles 56.09(Argon 73.40). 일반 코딩·명령줄 에이전트 작업도 약하다고 스스로 밝혔다.

## 같은 날 — 얀덱스 Alice AI 80B-A3B
- 얀덱스가 **Alice AI Foundation 80B-A3B Base** 가중치를 Apache 2.0으로 공개했다. 80B 중 토큰당 약 3B만 쓰고 문맥 25.6만 토큰. 여러 벤치마크에서 더 큰 DeepSeek V4 Flash·Nemotron 3 Super 베이스 모델을 이겼다는 회사 주장이다. 대화용으로 다듬기 전 **베이스 모델**이라 바로 쓰기보다 미세조정 재료다([HuggingNews, 11/27](https://huggingnews.com/ai/yandex-open-sources-alice-ai-80b-model-with-3b-active-parameters-per-tok-9ef66670)).

## 왜 중요한가
- **특화 모델의 공식:** 범용 베이스 + 전문가 주석 보상 + 실서비스 데이터. 의료처럼 ‘틀리면 안 되는’ 분야에서 공개 모델이 비공개 최상위권과 붙기 시작했다.
- **점수의 함정:** 같은 모델이 대화형 평가(HealthBench)에선 1등급, 시험·진단형에선 한참 뒤. “의료 AI 몇 점”이라는 한 줄 헤드라인은 어떤 시험이냐에 따라 뒤집힌다.
- 개인이 쓸 모델은 아니다. 하지만 병원·보험사가 **데이터를 밖으로 안 내보내고** 자체 서버에 의료 에이전트를 올릴 선택지가 MIT로 생겼다는 점이 크다. 모든 점수는 회사 자체 측정이다.

출처: [MarkTechPost](https://www.marktechpost.com/2026/11/28/ant-group-lingsante-3-1-flash-open-source-medical-ai/) · [the-ai.news](https://www.the-ai.news/en/ant-group-ling-sante-open-weight-moe-model/) · [HuggingNews(얀덱스)](https://huggingnews.com/ai/yandex-open-sources-alice-ai-80b-model-with-3b-active-parameters-per-tok-9ef66670)
