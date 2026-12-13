---
title: "AI 모델: 알레프 알파 ‘Bienenelfe-Mini’ — 전체 119억, 실제로 일하는 건 6.5억 파라미터. GPU 한 장으로 돌리고 노드 하나로 강화학습까지. 학습 단계별 체크포인트를 전부 공개한 ‘연구용 크리스마스 선물’"
date: 2026-12-14T07:00:00+09:00
category: "AI 모델"
slug: "aleph-alpha-bienenelfe-mini"
summary: "독일 알레프 알파가 12/12 영어·독일어 추론 MoE 모델 Bienenelfe-Mini를 Apache 2.0으로 공개했다. 총 11.9B 중 토큰당 0.65B만 활성화(전문가 384개 중 6개)되고, 256K까지 학습·1M까지 외삽 컨텍스트, 추론 강도 4단계와 도구 호출을 지원한다. 원래 상위 모델(78.1B) 학습법을 미리 시험하던 ‘실험용 모델’인데, 회사 측정으로 활성 파라미터 6배 이상인 밀집 모델들보다 종합 점수가 높았고 상위 모델 성능의 중앙값 83~89%를 유지했다. 베이스·SFT·RL 등 학습 단계마다 체크포인트를 공개했다. 회사는 연구용이며 실서비스용이 아니라고 밝혔다."
---

## 한줄 요약
‘작지만 쓸 만한’ 모델의 기준이 **활성 파라미터 1B 미만**까지 내려왔다. 그리고 이번엔 완성품만이 아니라 **만드는 과정 전체**를 열었다([Aleph Alpha 블로그, 12/12](https://aleph-alpha.com/en/blog/bienenelfe-mini/)).

## 무엇인가
| 항목 | Bienenelfe-Mini | (참고) Bienenelfe 1.0 |
|---|---|---|
| 총 파라미터 | 11.9B | 78.1B |
| 토큰당 활성 | **0.65B** | 3.46B |
| 전문가(전체/활성) | 384 / 6 | 384 / 6 |
| 사전학습 토큰 | 10T | 20T |
| 컨텍스트 | 256K 학습, 1M 외삽 | 같음 |
- 영어·독일어 추론 모델. 추론 강도 none/low/medium/high, 도구 호출 지원.
- **GPU 한 장**으로 추론, **노드 하나**로 강화학습 가능. vLLM·transformers·llama.cpp(GGUF) 지원.

## 성능(회사 측정)
- 사후학습 후 종합 점수 65.5% — 비교한 Qwen3.5·Gemma 4·Granite 4.0 등 오픈 모델보다 높고, **활성 파라미터가 6배 이상인 밀집 모델**도 앞섰다고 주장.
- 상위 모델 Bienenelfe 1.0·1.1 성능의 **중앙값 89%·83%**를 활성 파라미터 약 5분의 1로 유지.
- 폐쇄형 질문에서 **모르면 답하지 않는 것(기권)에 보상**을 주는 학습을 추가했다.

## 왜 중요한가
- **학습 단계별 체크포인트**(베이스, SFT, RL 전후, 중간 체크포인트)를 모두 공개한 점이 드물다. “사후학습이 모델을 어떻게 바꾸나”를 작은 예산으로 직접 들여다볼 수 있다.
- 0.65B 활성이면 노트북·미니 PC에서도 빠르게 돈다. 다만 **영어·독일어 전용**이라 한국어 작업에는 맞지 않는다 — 로컬 분류·도구 호출 실험용 정도로 보면 된다.
- 유럽 AI 기업이 ‘가장 큰 모델’ 대신 **‘연구자 생태계’**로 존재감을 만드는 방식이기도 하다.

## 주의할 점
- 회사가 **연구용이며 실서비스 배포용이 아니다**라고 명시했다. 벤치마크는 자체 측정.

## 출처
- [Aleph Alpha — Bienenelfe-Mini: A Capable MoE for Research (12/12)](https://aleph-alpha.com/en/blog/bienenelfe-mini/)
- [Hugging Face — Aleph-Alpha/Bienenelfe-Mini](https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini)
- [MarkTechPost — Aleph Alpha Releases Bienenelfe-Mini (12/13)](https://www.marktechpost.com/2026/12/13/aleph-alpha-bienenelfe-mini-moe-model/)
