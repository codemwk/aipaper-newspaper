---
title: "TradingView MCP의 Pine Script 컴파일러 연동과 오픈소스 AI 퀀트 플랫폼 ‘JASTX’ — “복붙 디버깅”과 “하드코딩 안전장치”의 두 갈래"
date: 2026-12-22T06:56:00+09:00
category: "AI 트레이딩"
slug: "tradingview-mcp-pine-script-jastx"
summary: "AI 트레이딩 도구 생태계에서 실전성이 높은 두 흐름이 나란히 자리 잡고 있다. TradingView 공식 MCP 서버는 실제 Pine Script 컴파일러와 백테스팅 엔진을 연결하는 8개 도구를 추가해 챗봇-에디터 간 복사·붙여넣기 디버깅 루프를 닫았고, TradingView 출신 개발자들이 공개한 MIT 오픈소스 플랫폼 ‘JASTX Market’은 Rust 기반 NautilusTrader 백테스터, 4인 AI 퀀트 위원회, 그리고 설정으로 끌 수 없는 하드코딩 서킷브레이커를 한 패키지로 묶었다."
---

## 한줄 요약
AI로 매매 전략을 짜고 검증할 때 가장 큰 골칫거리인 **① 컴파일 오류 복붙 반복**과 **② 에이전트 폭주 방지**를 각각 정면으로 푼 두 도구, **TradingView 공식 MCP(Pine Script 지원)**와 **오픈소스 JASTX Market**을 묶어 짚어 본다.

## 1) TradingView MCP: 컴파일러·백테스트 루프를 닫다
- 그동안 AI에게 Pine Script를 짜 달라고 하면 v5·v6 문법을 섞거나 없는 함수를 지어내, 사용자가 에디터에 붙여 넣고 오류 메시지를 다시 챗봇에 옮기는 반복이 피할 수 없었다.
- TradingView 공식 MCP(`https://mcp.tradingview.com/mcp`)는 최근 **Pine Script 전용 도구 8개**를 추가했다([TradingView Blog](https://www.tradingview.com/blog/en/tradingview-mcp-pine-script-and-daily-limits-62532/)).
  - **검증·실행:** `validate_pine_script`(줄·열 단위 실제 컴파일러 오류 반환), `run_pine_indicator`(실제 심볼·타임프레임 플롯 값 계산), `run_pine_backtest`(지정 기간 Deep Backtesting 전략 리포트 반환).
  - **검색·저장:** 내 스크립트·오픈소스 조회(`search_pine_scripts`, `get_pine_script_source` — 보호·초대 전용 스크립트는 비공개 유지)와 계정 저장(`create/update_pine_script`, **컴파일 실패 코드는 저장 거부**).
- 대신 요금제 등급별로 **일일 MCP 호출 한도**가 도입돼, 무제한 자동 탐색보다는 전략 작성·검증 보조 용도에 맞게 설계됐다.

## 2) JASTX Market: Rust 엔진 + 4에이전트 위원회 + 하드코딩 안전장치
- TradingView 생태계 인프라 출신 엔지니어·퀀트들이 12월 **MIT 라이선스 100% 오픈소스**로 공개한 풀스택 AI 퀀트 플랫폼이다([Complete AI Training, 12/07](https://completeaitraining.com/news/tradingview-veterans-launch-open-source-ai-quantitative/)).
- **백테스트와 변환기:** Rust 기반 **NautilusTrader** 엔진과 Man Group의 **ArcticDB** 시계열 저장소를 묶었고, TradingView Pine Script(v4/v5/v6)를 NautilusTrader 파이썬 코드로 바꿔 오프라인 백테스트하는 **Pine Lab 트랜스파일러**를 내장했다.
- **4인 AI 퀀트 데스크:** 거시 레짐(VIX·SPY EMA200), 기술적·RSI-2 스캐너, 리스크 책임자(VaR·CVaR·Sortino·Calmar 계산), 전략 아키텍트(0~100 합의 점수) 4개 에이전트가 분업한다.
- **주목할 안전장치:** 일일 손실 한도, 주문 명목금액 상한, VIX 연동 현금 비중 하한을 옵션이 아니라 **실행 계층(Capital Vault)에 하드코딩된 서킷브레이커**로 박았고, Interactive Brokers 실행기도 기본값이 페이퍼 트레이딩이며 명시적 플래그 없이는 실거래로 전환되지 않는다. 셀프호스팅은 무료, 관리형 저지연 피드·LLM을 포함한 Pro Quant는 월 999달러다.

## 실전 시사점
지난번 저장하신 MT5 MCP 안전 계층(RiskGate 등)과 정확히 같은 교훈이다. 전략 아이디어·컴파일 검증은 공식 MCP로 에이전트에게 맡기되, **주문 실행 앞단의 손실 한도와 실거래 잠금은 에이전트 프롬프트가 아니라 실행 코드에 하드코딩**하는 구조가 표준으로 굳어지고 있다.
