---
title: "AI 모델: 그라파나 ‘Gavel-1’ — 에이전트가 “시킨 일을 제대로 했나”만 판정하는 심판 모델. 오류 없이 조용히 틀리는 세션을 잡는다. 사내 시험서 Haiku 5.5보다 22점 높고 비용은 약 4분의 1, 5B·2B는 Apache 2.0 공개"
date: 2026-12-13T07:30:00+09:00
category: "AI 모델"
slug: "grafana-gavel-1-judge"
summary: "그라파나 랩스가 12/10 에이전트 대화 판정용 결정 모델 Gavel-1 제품군을 공개했다. 세션을 한 번 읽고 생각 과정 없이 실패·부분·통과 확률만 낸다. 최대 모델은 Perplexity Decider 1.3을 LoRA 미세조정해 Grafana Cloud 비공개 프리뷰, Gavel-1 Flash(5B, Decider Flash 1.3 기반)·Nano(2B, d3-nano 기반)는 Apache 2.0 오픈 웨이트. 사내 벤치마크 JudgeBench(94개 작업 538세션)에서 Gavel-1 88.2점 vs Haiku 5.5 66.0점, ‘끝난 것처럼 보이지만 근거 없는’ 어려운 세션에선 90.7 vs 50.3. 비용 약 1/4, 세션당 약 1.1초(Haiku 4.5초). Flash는 Haiku와 비슷한 점수에 비용 4%. 학습은 합성 세션 455개뿐. Nano는 아직 단독 판정용으론 부족(나쁜 세션 45% 통과). 내부 벤치마크라 독립 재현 불가."
---

## 한줄 요약
에이전트의 가장 무서운 실패는 **에러 없이 그럴듯하게 틀리는 것**이다. Gavel-1은 모든 세션을 읽고 *“사용자가 시킨 걸 다 했나?”*에 **실패/부분/통과 확률**로 답하는 전용 심판이다([그라파나 블로그, 12/10](https://grafana.com/blog/introducing-gavel-1/)).

> 지난번 저장하신 Clef 결정 모델과 이어지는 소식 — 문장 대신 ‘판정’만 내는 결정 모델이 이번엔 ‘에이전트 감독’ 용도로 특화됐다.

## 제품군
| 모델 | 기반 | 공개 |
|---|---|---|
| Gavel-1 | Perplexity Decider 1.3 | Grafana Cloud 비공개 프리뷰 |
| Gavel-1 Flash (5B) | Decider Flash 1.3 | **Apache 2.0**, Hugging Face. GPU 24GB 권장 |
| Gavel-1 Nano (2B) | d3-nano | **Apache 2.0**. GPU 12GB 권장 |

## 판정 예
사용자가 *“결제 관련 **긴급** 알림만”* 요청 → 에이전트가 알림 3개를 올렸는데 하나가 ‘경고’ 등급 → Gavel-1은 **‘실패’**에 가장 높은 확률. 팀은 확률 임계값을 정해 사람 검토로 넘긴다.

## 숫자 (그라파나 사내 벤치마크 JudgeBench)
| 항목 | Gavel-1 | Haiku 5.5 |
|---|---|---|
| 종합 점수 | **88.2** | 66.0 |
| 어려운 세션(끝난 듯 보이나 근거 없음) | **90.7** | 50.3 |
| 비용 | 약 1/4 | 1,000세션당 1.77달러 |
| 속도 | 세션당 약 1.1초 | 약 4.5초 |
- Flash는 Haiku 5.5와 **오차 범위 내 같은 점수**를 **비용 4%**로.
- 자체 GPU 하나는 월 **약 330만 세션** 이상이면 Haiku보다 싸진다는 추정(GPU 한 대 풀가동 시 월 약 1,300만 세션).

## 만든 방법 — 의외로 작다
- 전체가 아니라 **가중치 2% 미만의 LoRA 어댑터**만 학습.
- 학습 데이터는 **합성 세션 455개(81개 작업)**. *“선생님이 시험 문제 내듯”* 과제마다 잘한 답·미완성 답·실수 심은 답을 만들었다.
- 그라파나는 이 레시피를 *“라벨된 예시 수백 개 + 오픈 모델 + GPU”*면 각자 에이전트용으로 반복할 수 있다고 했다.

## 한계 (회사 명시)
- JudgeBench는 **내부 합성 벤치마크** — 독립 재현 불가. 자기 라벨 데이터로 먼저 검증할 것.
- 확률이 완벽히 보정되지 않았다(“80% 실패” ≠ 실제 80%).
- **Nano는 단독 판정용으로 아직 부족**(나쁜 세션의 45%를 통과시킴).
- 중대한 결정은 사람 검토, 접근 권한·승인 체크는 심판 **바깥**에 둘 것.

## 왜 중요한가
- 에이전트가 밤새 도는 시대(GPT-6.3 Astra 24시간 모드, Claude Duet)에 **“무엇을 했나”의 로그만큼 “제대로 했나”의 채점**이 필요하다. 그 채점을 큰 상용 모델 대신 **로컬 5B 모델**로 싸게 돌릴 수 있게 됐다.
- 개인 봇 운영에도 적용 가능하다. 예: 매일 아침 봇 작업 로그를 Flash로 채점해 ‘부분/실패’만 요약 받기.

## 출처
- [Grafana Labs — Introducing Gavel-1 (12/10)](https://grafana.com/blog/introducing-gavel-1/)
- [Hugging Face — grafanalabs/gavel-1-flash](https://huggingface.co/grafanalabs/gavel-1-flash)
- [Grafana Cloud 문서 — Judge task completion with Gavel-1](https://grafana.com/docs/grafana-cloud/observe-and-act/agent-observability/evaluate-and-improve/judge-task-completion-with-gavel-1/)
