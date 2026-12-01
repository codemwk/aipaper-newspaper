---
title: "AI 모델: 아마존 ‘Ergo’ — 전체 1.1조·활성 550억 파라미터 코딩·에이전트 모델을 가중치째 공개. Bedrock에선 입력 100만 토큰당 1달러, 초당 400토큰+"
date: 2026-12-02T07:10:00+09:00
category: "AI 모델"
slug: "amazon-ergo-open-weights"
summary: "아마존 Frontier Model Research가 12/1 Ergo-1.0을 공개했다. 1.1조 파라미터 MoE(토큰당 550억 활성), 100만 토큰 문맥, 최대 출력 12.8만 토큰. 가중치는 Hugging Face에 무료 상업 이용 라이선스(이용 정책 준수 조건)로 풀렸고, Amazon Bedrock에선 입력 1달러·출력 3달러(100만 토큰당), Trainium3에서 초당 400토큰 넘게 나온다. 텍스트 전용이고 항상 추론 모드로 돈다. Claude Code(LiteLLM 프록시 필요)·Codex·Kiro·OpenCode에 붙일 수 있다."
---

## 한줄 요약
그동안 아마존은 ‘남의 모델을 파는 클라우드’였다. Ergo는 **직접 만든 대형 모델을, 그것도 가중치째** 내놓은 첫 큰 수다([아마존 발표, 12/1](https://www.aboutamazon.com/amazon-ergo), [Bedrock 모델 카드](https://docs.aws.amazon.com/bedrock/latest/userguide/model-card-amazon-ergo-1-0.html)).

## 무엇인가
| 항목 | 내용 |
| --- | --- |
| 구조 | MoE 트랜스포머, 층마다 전문가 256개 중 8개 + 공유 1개 사용 |
| 크기 | 전체 1.1조, 토큰당 활성 550억 |
| 문맥 / 출력 | 100만 토큰 / 최대 12.8만 토큰 |
| 입력 | **텍스트만** (이미지·스크린샷 불가) |
| 추론 | 항상 ‘생각’ 모드 — 어려운 일엔 유리, 쉬운 일엔 출력 토큰이 더 든다 |
| 라이선스 | Amazon Ergo Open-Weights License — 무료, 수정·재배포·상업 제품 탑재 가능(이용 정책 준수 조건) |

## 쓰는 법 두 가지
- **Bedrock:** 입력 1달러·출력 3달러·캐시 읽기 0.03달러(100만 토큰당, 글로벌 기준; 미국 한정 경로는 10% 비쌈). 초당 400토큰+, ‘터보’ 모드는 초당 2,200토큰으로 제한 프리뷰(가격 미정). 프롬프트·출력 미보관, 운영자 접근 차단. **중국에선 제공 안 함**([AWS 공지](https://aws.amazon.com/about-aws/whats-new/2026/11/amazon-ergo-open-weight-foundation-model-amazon-bedrock/)).
- **내 하드웨어:** SGLang·vLLM이 첫날부터 지원. 다운로드 크기는 MXFP4 626GB, MXFP8 1.17TB, BF16 2.22TB([Hugging Face](https://huggingface.co/Amazon-FMR/Ergo-mxfp8)) — 개인 PC가 아니라 서버급 이야기다.
- 회사 발표 코딩 점수는 DeepSWE 74.2%, Terminal-Bench 4.0 46.2% 등.

## 같은 날 대비: StepFun Step 5
중국 StepFun도 12/1 Step 5를 정식 출시했지만 **API 전용**(입력 1달러·출력 2.7달러, 100만 토큰 문맥)이고 가중치는 “곧”이라고만 했다([ORIENS](https://ai-oriens.com/en/news/stepfun-step-5-official/)). ‘공개 가중치’를 먼저 약속하고 나중에 푸는 관행과 달리, 아마존은 **첫날 바로 풀었다.**

## 왜 중요한가
- 코딩 에이전트를 돌리는 입장에선 **출력 3달러대 + 빠른 속도 + 자가 호스팅 선택지**가 한 번에 생겼다. 단가가 비싼 모델로 매일 반복 작업(리팩터링·테스트 수정)을 돌린다면 Bedrock에서 같은 작업을 비교해 볼 만하다.
- 주의: 지식 기준일이 Bedrock 문서는 2026년 5월, Hugging Face 카드는 6월로 서로 다르게 적혀 있다. 이미지 입력이 안 되니 화면 캡처를 보고 고치는 디자인·UI 작업엔 맞지 않는다.
