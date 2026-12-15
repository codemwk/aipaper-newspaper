---
title: "AI 모델: 엔비디아·구글이 같은 날 ‘결정 모델’ — Nemotron 3.5 Decision(8B, 오픈)은 판정 하나에 약 18ms, Gemini Decision 2는 출력 토큰 0원에 0.12~0.17초. 에이전트의 ‘잔판단’이 별도 시장이 됐다"
date: 2026-12-16T07:00:00+09:00
category: "AI 모델"
slug: "nemotron-decision-gemini-decision-2"
summary: "12/15 엔비디아가 첫 결정 모델 Nemotron 3.5 Decision(8B, 오픈 웨이트, Hugging Face NVFP4·BF16)을, 구글이 Gemini Decision 2를 냈다. 둘 다 글을 쓰지 않고 ‘상태·질문·선택지’를 받아 선택지마다 확률을 돌려준다. 엔비디아 쪽은 RTX PRO 6000 한 장에서 판정당 중앙값 약 18ms, Thoughtworks 은행 비서 시험에서 숨은 프롬프트 인젝션 66건 중 59건 탐지(메시지당 0.48초 vs 추론 모델 14.2초), SAP 송장 업무 4,062건 중 98.7% 정답. 구글 쪽은 입력 100만 토큰당 0.10달러·출력 0원, API 지연 120~170ms, 출시 한 달간 300억 건 판정. 엔비디아는 결정 모델이 9월 중순~10월 말 OpenRouter 요청의 20% 이상을 차지했다고 밝혔다."
---

## 한줄 요약
에이전트가 매 단계 하는 “이 도구 써도 돼? 이거 위험해? 끝났어?” 같은 **짧은 판단을 큰 모델에서 떼어내는 흐름**에 엔비디아와 구글이 동시에 들어왔다.

- 지난번 저장하신 Clef(결정 모델) 계열과 이어지는 소식입니다 — 12/12호 Cloudflare Clef 2, 12/13호 Grafana Gavel-1에 이어 대형 플레이어 둘이 합류.

## 결정 모델이 뭐였더라
- 입력 세 가지: **상태**(티켓·문서·에이전트가 하려는 행동 등), **질문**, **선택지**(목록·예/아니오·점수 루브릭).
- 출력: 글 대신 **선택지별 확률**. 그래서 빠르고, “얼마나 확신하나”를 숫자로 알 수 있다 → 확신이 낮으면 큰 모델이나 사람에게 넘기면 된다.

## Nemotron 3.5 Decision (엔비디아)
| 항목 | 내용 |
|---|---|
| 크기·공개 | 8B, 오픈·커스터마이즈 가능. Hugging Face(NVFP4 권장, BF16) |
| 두 모드 | **fast**: 입력을 한 번 읽고 여러 질문을 한 번에 / **accurate**: 질문마다 입력과 함께 다시 읽음(긴 문서에 유리) |
| 속도 | RTX PRO 6000 한 장, 판정당 중앙값 약 18ms(5~10B급 중 최저, 회사 발표) |
| 보안 | Thoughtworks 은행 비서 벤치: 숨은 프롬프트 인젝션 66건 중 59건, 민감정보 입력 72건 중 72건 탐지. 메시지당 0.48초 vs 같은 점검을 추론으로 한 Nemotron 3.5 Lightning 14.2초 |
| 업무 판정 | SAP 송장-지급 흐름: 규칙을 프롬프트에 적고 4,062건 중 98.7% 정답, 중복 송장 거의 100% 탐지 |
| 파인튜닝 | Docusign 문서 분류 F1 약 66→82%(짧은 LoRA), CrowdStrike 보안 탐지 정확도 상대 15%↑·연산 약 1/5 |
| 실행 | OpenRouter, SageMaker, Google Cloud, Foundry, vLLM·SGLang·llama.cpp 등. 라우터 NeMo Switchyard와 짝 |

## Gemini Decision 2 (구글)
| 항목 | 내용 |
|---|---|
| 입력 | 텍스트·이미지·오디오·영상·PDF 기본 지원, 256K 장문맥 개선 |
| 가격 | 입력 100만 토큰당 **0.10달러, 출력 0원**(1세대와 같은 가격) |
| 지연 | API 왕복 120~170ms |
| 사용량 | 지난달 Decisions API 출시 후 판정 **300억 건+** |
| 제공 | Google AI Studio, Gemini for business(공개 미리보기) |

## 왜 중요한가
- 엔비디아 글에 따르면 결정 모델은 **9월 중순 처음 등장해 10월 말 OpenRouter 요청의 20% 이상**을 차지했다. ‘텍스트 생성 다음으로 많이 불리는 모델 종류’가 됐다는 뜻.
- 패턴이 정리되고 있다: **큰 모델 = 계획, 결정 모델 = 수백 번의 예/아니오.** 오늘 GitHub 기사 freefall도 정확히 이 구조다.
- 실전 응용: 자동매매 봇이라면 “이 신호가 규칙 A~C를 모두 만족하나?”, “이 주문이 일일 손실 한도를 넘나?” 같은 **사전 점검을 18ms짜리 로컬 판정**으로 붙일 수 있다. 확률이 애매하면 사람 확인으로 넘기는 설계가 자연스럽다.

출처: [NVIDIA 기술 블로그(12/15)](https://developer.nvidia.com/blog/nvidia-nemotron-3-5-decision-brings-fast-accurate-decisions-to-ai-agents/) · [Google — Gemini Decision 2(12/15)](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/)
