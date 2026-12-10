---
title: "AI 트레이딩: 스위스 은행 Dukascopy, JForex에 무료 ‘AI 전략 코더’ — 아이디어를 말로 쓰면 코딩·컴파일·디버깅·데모 백테스트까지. 내장 비서냐, MCP로 ChatGPT·Claude 직접 연결이냐 고르는 구조"
date: 2026-12-11T07:35:00+09:00
category: "AI 트레이딩"
slug: "dukascopy-jforex-ai-assistant"
summary: "FINMA 규제를 받는 스위스 Dukascopy Bank가 12/10 JForex 플랫폼에 무료 AI Trading Assistant를 넣었다. 매매 아이디어를 평문으로 설명하면 전략·커스텀 지표 코드를 만들고 컴파일·디버깅을 돕고, 데모 계좌에서 백테스트한 뒤 라이브 JForex 계좌로 가져갈 수 있다. 지금은 데모 전용. 별도로 6월부터 MCP로 ChatGPT·Claude 같은 외부 AI를 JForex 데모 계좌에 연결해 주문·포지션 관리를 시킬 수 있었다. 이로써 JForex도 MT5가 7월 Build 6030에서 갖춘 ‘내장 비서 + 외부 에이전트’ 두 경로를 모두 갖췄다. 참가비 없는 실계좌 기반 FX Challenge(자본 최대 900%·9,000달러 한도)도 함께 소개."
---

## 한줄 요약
브로커들의 AI 경쟁이 **‘내장 전략 코더 + MCP 개방’** 이라는 같은 공식으로 수렴하고 있다. 이번엔 스위스 은행 계열 플랫폼 차례다([GlobeNewswire 보도자료](https://www.globenewswire.com/news-release/2026/12/10/3418851/0/en/dukascopy-introduces-jforex-ai-assistant-a-no-fee-fx-challenge-and-unveils-stock-trading-platform-updates.html)).

## JForex AI Trading Assistant
- **무엇:** JForex 안에 통합된 무료 비서. 아이디어를 평문으로 → **전략·커스텀 지표 코드 생성, 컴파일, 디버깅**.
- **흐름:** 데모에서 만들고 백테스트 → 코드를 **라이브 JForex 계좌로 가져가기**. 비서 자체는 현재 **데모 계좌 전용**.
- **차별점(회사 주장):** 범용 챗봇이 아니라 트레이딩 업무와 JForex 환경에 맞춘 비서. 아이디어·구현·테스트를 한 플랫폼 안에서 끝낸다.

## 두 갈래 선택
1. **내장 비서** — 이번 발표.
2. **MCP로 내 AI 연결** — 6월부터 ChatGPT·Claude 등이 JForex **데모** 계좌에서 주문·포지션 관리. 당시 라이브 지원은 2026년 여름~가을 예정이라 했지만 이번 발표엔 라이브 지원 언급이 없다([Finance Magnates](https://www.financemagnates.com/forex/technology/dukascopy-bank-adds-free-ai-assistant-that-writes-trading-strategies/)).

## 업계 지형
| 플랫폼 | 내장 AI | 외부 에이전트 |
|---|---|---|
| MetaTrader 5 | Build 6030(7월) EA 작성·디버깅 비서, 첫 3주 1조 토큰+ | Codex·Claude Code 연동 |
| cTrader | — | AI Agent Connect(MCP 서버 2개: 계좌·주문·시세) |
| JForex | **AI Trading Assistant(12/10, 데모)** | MCP(6월~, 데모) |

## 함께 나온 것
- **FX Challenge:** 참가비 없이 **실계좌**로 진행하는 프랍형 프로그램. 100달러부터 입금, 자기자본의 최대 900%(상한 9,000달러)까지 추가 자본. 대부분의 프랍펌이 데모 평가에 참가비를 받는 것과 반대.
- 주식·ETF CFD 2.5만 종목 플랫폼을 JForex 4 데스크톱·웹·앱에서 바로 열기.

## 왜 중요한가
- 데모 → 백테스트 → 라이브로 **코드를 옮기는 지점**에 사람이 끼게 설계됐다. AI가 짠 전략이 바로 실계좌에서 돌지 않는다는 점에서, 지금 단계의 합리적인 안전선이다.
- MT5 사용자에게도 시사점: 브로커마다 MCP 개방이 표준이 되면 **같은 에이전트가 여러 플랫폼을 오가는** 구조(전략은 한 곳, 실행은 여러 곳)가 현실이 된다. 다만 레버리지 CFD는 손실 위험이 크다는 경고는 그대로다.

## 출처
- [GlobeNewswire — Dukascopy Introduces JForex AI Assistant (12/10)](https://www.globenewswire.com/news-release/2026/12/10/3418851/0/en/dukascopy-introduces-jforex-ai-assistant-a-no-fee-fx-challenge-and-unveils-stock-trading-platform-updates.html)
- [Finance Magnates — Dukascopy Bank Adds Free AI Assistant (12/10)](https://www.financemagnates.com/forex/technology/dukascopy-bank-adds-free-ai-assistant-that-writes-trading-strategies/)
