---
title: "AI 트레이딩: ‘TradingView Desktop MCP’ — 윈도우 데스크톱 앱과 MT5를 CDP·MCP로 엮는 오픈소스 시그널 브리지, 어디까지 쓸 만한가"
date: 2026-12-24T06:54:00+09:00
category: "AI 트레이딩"
slug: "tradingview-desktop-mcp-mt5-bridge"
summary: "윈도우 TradingView 데스크톱 앱과 MetaTrader 5(MT5) 터미널을 하나의 MCP 서버 세트로 묶는 오픈소스 프로젝트 ‘TradingView Desktop MCP’(Unjoselo, Python, MIT)가 12월 21일 공개됐다. Chrome DevTools Protocol(CDP)로 본인 세션의 TradingView 차트·Strategy Tester·Pine Script를 제어하고, mt5_server.py를 통해 MT5 계좌·포지션·SL/TP 시장가 주문까지 연결한다. 다만 초기 소규모 레포이고 CDP 비공식 제어 방식이라 실계좌 적용 전 철저한 데모·리스크 검증이 필수다."
---

## 한줄 요약
지난번 저장하신 **TradingView MCP·MT5 MCP 스택** 흐름과 이어지는 오픈소스 브리지다. 12월 21일 BestMCP에 등재된 **TradingView Desktop MCP**(작성자 Unjoselo, Python, MIT)는 **윈도우 TradingView 데스크톱 앱과 MT5 터미널을 Claude Code·Codex CLI·Cursor 등 MCP 클라이언트에서 동시에 제어**할 수 있게 엮어 준다([BestMCP, 12/21](https://bestmcp.it/finance/tradingview-desktop-mcp/)).

## 어떻게 동작하나
- **TradingView 제어(`server.py`):** Chrome DevTools Protocol(CDP)을 통해 사용자가 이미 로그인해 둔 Windows TradingView Desktop 앱의 `TradingViewApi`에 붙는다. 심볼·타임프레임 변경, 차트 스크린샷 캡처, 보조지표(studies) 조작, Strategy Tester 리포트 읽기, Pine Script 편집·컴파일을 지원한다.
- **MT5 주문 연동(`mt5_server.py`):** 로컬 MT5 터미널의 계좌 상태, 심볼 정보, OHLCV 캔들, 보유 포지션 조회뿐 아니라 **SL/TP 포함 시장가 주문과 포지션 청산**까지 노출하며, TradingView 지표 시그널을 MT5 주문으로 미러링하는 브리지를 포함한다.
- **로컬 stdio 전송:** 별도 클라우드 서버를 거치지 않고 윈도우 머신 안에서 로컬 MCP(stdio)로 통신한다.

## 냉정하게 따져볼 한계와 리스크
- **초기 프로젝트:** 공개 시점 기준 GitHub 스타 1·포크 2 수준의 극초기 개인 레포지토리다. 프로덕션 안정성이나 커뮤니티 검증이 아직 없다.
- **CDP 기반 비공식 연동:** TradingView Desktop 앱 업데이트로 내부 `TradingViewApi` 구조가 바뀌면 언제든 깨질 수 있다.
- **주문 권한 안전장치:** `mt5_server.py`가 시장가 주문·청산 도구를 직접 여는 만큼, 리스크 게이트(최대 랏·일일 손실 한도·중복 주문 차단) 없이 에이전트에 실계좌를 바로 물리는 것은 매우 위험하다.

## 실무 활용 포인트
- 윈도우 환경에서 TradingView 리서치·백테스트 결과를 빠르게 캡처하고 Pine Script를 반복 수정하는 **차트·리서치 자동화 용도**로 먼저 참고하되, MT5 주문 브리지는 반드시 데모 계좌와 별도 리스크 레이어 뒤에서 검증하는 접근이 안전하다.
