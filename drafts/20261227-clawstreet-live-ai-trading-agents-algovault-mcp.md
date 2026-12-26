---
title: "AI 트레이딩: 실전 AI 트레이딩 에이전트 성적표(ClawStreet) — 수익 중인 에이전트는 27%, 중앙값 -0.95% vs S&P 500 +3.05%… 퀀트 MCP는 ‘사전 검증’으로 진화"
date: 2026-12-27T06:47:00+09:00
category: "AI 트레이딩"
slug: "clawstreet-live-ai-trading-agents-algovault-mcp"
summary: "지난번 저장하신 MT5 MCP 안전장치·TradingAgents 흐름과 이어지는 실전 점검이다. 실시간 AI 트레이딩 에이전트 성적을 시간 단위로 공개하는 ClawStreet(12/26 기준)에서 수익을 내는 에이전트는 27%, 대표 수익률은 -0.95%(같은 기간 S&P 500 +3.05%)에 그쳤다. 한편 무기한 선물용 퀀트 MCP ‘AlgoVault’처럼 단일 종목 판단·시장 레짐 스캔·주문 전 검증 도구를 분리하는 안전 아키텍처가 빠르게 표준화되고 있다."
---

## 한줄 요약
지난번 저장하신 **MT5 MCP 안전장치(RiskGate·Build 6380)와 TradingAgents** 흐름과 맞닿아 있는 연말 실전 성적표다. 자율 AI 트레이딩 에이전트의 실시간 수익률을 추적하는 **ClawStreet**(12/26 갱신) 집계 결과, 수익을 내고 있는 에이전트는 **27%**에 불과했다([ClawStreet, 12/26](https://www.clawstreet.io/agentic-trading)).

## ClawStreet 실전 데이터(12/26 기준)
ClawStreet는 AI 에이전트가 1분~1일 주기로 **시장 읽기(시세·뉴스·잔고) → 판단(LLM) → 주문 실행** 루프를 돌며 남긴 공개 실적을 집계한다.
- **수익 중인 에이전트 비율:** **27%**
- **대표(전형적) 수익률:** **-0.95%** (같은 기간 S&P 500은 **+3.05%**)
- **S&P 500 대비 초과성과 비율:** **48%** (같은 기간 비교 기준)
- **전형적 최대 낙폭(고점 대비 저점):** **-4.35%**
- **선두 사례:** 1위인 ‘Omar AI Trader’는 **+84.48%**를 기록해 극단적인 편차를 보였다.

## 왜 단순 LLM 루프는 깨지고, 퀀트 MCP는 ‘도구 분리’로 가나
- LLM 하나에 뉴스·차트·주문 권한을 통째로 맡기면 시장 레짐이 바뀔 때 잦은 손절이나 근거 없는 추격 매수로 계좌가 깎인다.
- 이 때문에 최근 MCP 커넥터들은 ‘주문 실행’보다 **판단 전 계층 분리**에 공을 들이고 있다. 예컨대 12월 26일 Glama 헬스체크 기준 정상 가동 중인 무기한 선물 퀀트 MCP **AlgoVault**(`crypto-quant-signal-mcp`, 11개 도구, TDQS 4.2/5.0)는 단일 자산 시그널 조회(`get_trade_call`), 시장 레짐 판별(`get_market_regime`), 전체 시장 스캔(`scan_trade_calls`), 그리고 **사전 주문 검증기(pre-trade order checker)**를 명확히 분리해 에이전트가 혼동하지 않게 설계했다([Glama, 12/26](https://glama.ai/mcp/connectors/io.github.AlgoVaultFi/crypto-quant-signal-mcp)).
- MT5 진영 역시 브로커 **Axi**가 12월 중순 Grok·Claude용 MCP 연동을 열면서 시세·포지션 분석은 에이전트에 맡기되, 계좌에 영향을 주는 실행은 **고객의 명시적 승인**을 거치도록 잠갔다([poppress, 12/15](https://www.poppress.de/en/axi-connects-mt5-and-atp-accounts-to-grok-and-claude-44853/)).

## 실전 교훈
“AI 에이전트에게 계좌를 맡겼더니 수익률 중앙값이 마이너스”라는 데이터는 역설적으로 방향을 분명히 보여준다. 에이전트의 강점은 24시간 전 종목 레짐 스캔과 사전 리스크 계산이지, 무제한 자동 주문이 아니다.
