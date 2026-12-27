---
title: "AI 트레이딩: Coinbase, AI 에이전트에 예측시장 개방 — 주문안은 AI가 쓰고 모든 거래는 사용자가 승인"
date: 2026-12-28T07:00:00+09:00
category: "AI 트레이딩"
slug: "coinbase-agents-prediction-markets-approval"
summary: "Coinbase가 적격 미국 고객을 대상으로 Coinbase for Agents에 예측시장을 추가했다. 에이전트는 시장과 계약 규칙을 조사하고 주문안을 만들지만, 실제 주문마다 사용자의 승인이 필요하며 거래소가 1회·24시간 한도를 강제한다."
---

## 한줄 요약
Coinbase가 **Coinbase for Agents**의 거래 대상을 예측시장으로 넓혔다고 12월 25일(KST) X에서 발표했다. 에이전트가 가격 방향뿐 아니라 특정 사건의 발생 여부에 걸린 계약까지 다룰 수 있게 됐다([Coinbase 발표](https://x.com/coinbase/status/2136208904178843773), [Crypto Briefing](https://cryptobriefing.com/coinbase-prediction-markets-ai-agents/)).

## 조사부터 주문까지의 흐름
- **에이전트가 하는 일:** 진행 중인 시장을 찾고, 시장이 매긴 확률과 계약 규칙을 설명하며, 보유 포지션을 점검한 뒤 대화 안에서 주문안을 작성한다.
- **연결 방식:** Coinbase for Agents 커넥터·플러그인 또는 사용자 지정 Coinbase MCP 서버로 연결한다. 예측시장 전용 가입 절차와 고지 확인은 Coinbase 앱이나 웹에서 먼저 마쳐야 한다.
- **안전장치:** 사용자가 에이전트가 접근할 포트폴리오를 고르고, 1회 거래 한도와 최근 24시간 기준 한도를 설정한다. Coinbase 지원팀은 이 한도를 거래소가 강제하며 **모든 거래에 사용자 승인이 필요하다**고 설명했다([Coinbase Support](https://x.com/CoinbaseSupport/status/2136355376454881301)). 에이전트는 이 설정을 바꿀 수 없고 자금 출금 권한도 없다.

## 의미와 한계
지난 며칠간 다룬 개인투자자 AI 봇 급증과 달리, 이번 출시는 **완전 자동 실행이 아닌 ‘AI 초안 + 사람 승인’** 구조다. 제한을 프롬프트가 아니라 브로커 서버에 둔 점은 MT5 등 자동매매 브리지를 설계할 때도 참고할 만하다. 다만 대상은 적격 미국 고객으로 한정되고 주별로 이용 범위가 다르다. Coinbase도 AI가 실수할 수 있으며 투자금 전액을 잃을 수 있다고 경고한다.
