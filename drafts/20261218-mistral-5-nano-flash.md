---
title: "AI 모델: 미스트랄 ‘Mistral 5 Nano·Flash’ 프리뷰 — 엔비디아와 함께 만든 오픈 웨이트, 별명은 ‘NemoChonk’. Flash는 422B(활성 24B)로 입력 100만 토큰당 0.21달러, Nano는 95B(활성 7B)로 GPU 한 장에서. 라이선스는 ‘돈 많이 버는 곳만 별도 계약’"
date: 2026-12-18T07:00:00+09:00
category: "AI 모델"
slug: "mistral-5-nano-flash"
summary: "미스트랄 AI가 Mistral 5 제품군의 첫 두 모델 Nano와 Flash를 오픈 웨이트 프리뷰로 공개했다(12/17 전후 보도). 엔비디아·Nemotron Coalition과 함께 사전학습했고 사후학습은 미스트랄이 맡았다. Nano는 950억(활성 70억) 파라미터로 엔비디아 Hopper GPU 한 장에서 돌아가고, Flash는 4,220억(활성 240억)에 100만 토큰 컨텍스트, 에이전트·코딩용이다. API 가격은 Flash 입력 $0.21/출력 $0.60(캐시 입력 $0.025), Nano 입력 $0.105/출력 $0.30(캐시 $0.0125) per 100만 토큰. AA 지능지수에서 Flash 40.4, Nano 35.6. 사내 모노레포 PR 200개 코딩 과제 통과율은 Devstral 2 6% → Mistral Large 4 60% → Flash 77%. 라이선스는 수정 MIT인 ‘Mistral 5 Ecosystem Open-Weight License’로, 모델 서비스(MaaS) 사업이나 연매출 10억 달러 초과 조직은 별도 계약이 필요하다."
---

## 한줄 요약
“크기 대비 가장 좋은 오픈 모델”을 내세운 미스트랄의 새 제품군. 성능 1등보다 **‘같은 성능을 더 작고 싸게, 그리고 내 서버에서’**를 판다([Mistral 발표](https://mistral.ai/news/mistral-5/)).

## 두 모델
| | Mistral 5 Nano | Mistral 5 Flash |
|---|---|---|
| 크기 | 950억(활성 70억) MoE | 4,220억(활성 240억) MoE |
| 특징 | Hopper GPU **한 장**에서 실행 | 100만 토큰 컨텍스트, 에이전트·코딩용 |
| API 입력 / 캐시 입력 / 출력 (100만 토큰당) | $0.105 / $0.0125 / $0.30 | $0.21 / $0.025 / $0.60 |
| AA 지능지수 | 35.6 | 40.4 |

- 발표문 기준 AA 지능지수 비교: Inkling 2 Small 30.7, Tencent Hy4 34.6, Grok 4.7 35.4, Claude Haiku 5.5 36.5, DeepSeek V4.1 Flash 1214 40.6, Kimi K3.1 Pro 46.5. 미스트랄은 Flash·Nano가 오픈 웨이트 상위 5위 안에 2개 들었다며, 미국산 오픈 웨이트 모델보다 확실히 앞선다고 주장했다.
- 가중치는 Hugging Face에 저장소 이름 ‘NemoChonk-Nano-95B-A7B-Preview’, ‘NemoChonk-Flash-422B-A24B-Preview’로 올라와 있다. OpenRouter와 미스트랄 플랫폼에서도 쓸 수 있고, 유료 사용자는 Mistral Vibe에서도 쓸 수 있다.

## 미스트랄이 내세운 숫자
- **사내 코딩 과제:** 학습에 쓰지 않은 사내 모노레포의 병합 PR 200개를 과제로 만들었다. 통과율이 Devstral 2 **6%** → 10월 Mistral Large 4 **60%** → Mistral 5 Flash **77%**. Flash는 DeepSeek V4.1 Flash와 비슷하고 Claude Opus 5.5에 근접한다고 했다. Nano는 Mistral Large 4보다 잘하면서 **15배 넘게 빠르다**고 밝혔다.
- **어려운 에이전트 과제(사내 301개 멀티턴):** Flash 72.1%, Nano 66.7%, Mistral Large 4 27.6%, DeepSeek V4.1 Flash 1214 59.3%. 폐쇄형 최고 수준인 GPT-6.1 Sol 82.9%, Claude Opus 5.5 75.5%에는 못 미친다.
- **사이버 방어:** AA 사이버 지수에서 Nano 64, Flash 65. 미스트랄은 Nano가 자기보다 28배 큰 모델과 함께 오픈 모델 최고점을 공동 기록했고, GPU 한 장에서 돌아간다고 강조했다. 악성 사이버 요청 거부율도 높다고 했다. 정당한 공격 보안 작업은 KYC를 거치는 ‘Cyber Program’ 심사 파트너에게만 연다.
- **프런트엔드 디자인(사내 100과제):** Flash 74.6%, Nano 68.8%, Claude Haiku 5.5 69.7%, Claude Opus 5.5 88.7%.

## 라이선스 주의
- ‘Mistral 5 Ecosystem Open-Weight License’는 **수정 MIT**다. 미스트랄 표현으로는 “돈을 많이 버는 곳(모델 호스팅 사업자나 대기업)이 아니면 무료”.
- Hugging Face 모델 카드 기준으로 **모델 서비스(MaaS) 사업**을 하거나 **연매출 10억 달러 초과** 조직이 쓰려면 별도 계약이 필요하다. 테스트·벤치마크는 허용된다.

## 왜 중요한가
- 오픈 모델 경쟁의 축이 ‘가장 큰 모델’에서 **‘같은 점수를 더 적은 파라미터·비용으로’**로 옮겨 가고 있다. 자체 서버나 VPC에서 돌려야 하는 기업, 데이터가 밖으로 나가면 안 되는 금융·제조 쪽에 특히 의미가 있다.
- 다만 발표 수치가 대부분 **미스트랄 자체 평가**이거나 미스트랄이 인용한 제3자 지수다. ‘프리뷰’라는 표시대로 앞으로 개선이 예정돼 있다.

출처: [Mistral — Mistral 5. Nano and Flash](https://mistral.ai/news/mistral-5/) · [Hugging Face — Mistral 5 Nano Preview](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) · [Mistral 문서 — Mistral 5 Flash](https://docs.mistral.ai/models/mistral-5-flash)
