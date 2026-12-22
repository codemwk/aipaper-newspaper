---
title: "AI 트레이딩: MT5 내장 MCP(Build 6410) 실전 연결 가이드 — 1년치 MACD 백테스트 3초, 연결 전 ‘매매 잠금’이 필수인 이유"
date: 2026-12-23T06:50:00+09:00
category: "AI 트레이딩"
slug: "roboforex-mt5-mcp-build-6410-guide"
summary: "지난번 지면에서 다뤘던 MT5 Build 6380의 에이전트 툴 확장에 이어, RoboForex가 Build 6410 데모 계좌에 Claude Code·Codex를 직접 붙인 실전 검증 가이드를 공개했다(12/17 발행, 12/22 업데이트). MT5 내장 MCP 서버 3종(terminal·marketdata·metaeditor)을 통해 1년치 MACD 백테스트를 3초 만에 실행하면서도, 최초 연결 시 매매 권한을 완전히 잠그고 읽기 전용부터 시작하는 3단계 안전 절차를 강조했다."
---

## 한줄 요약
지난번 저장하신 **MT5 MCP 안전장치·Build 6380** 흐름과 바로 이어지는 실전 소식이다. 브로커 **RoboForex**가 최신 **MetaTrader 5 Build 6410** 데모 터미널에 Claude Code와 Codex 같은 외부 코딩 에이전트를 연결해 검증한 단계별 가이드를 공개했다([RoboForex 블로그, 12/22 업데이트](https://roboforex.com/blog/education/mt5-mcp/)).

## MT5 내장 MCP가 열어준 실전 워크플로우
- Build 6060에서 처음 도입되고 Build 6380에서 40개 이상 도구가 추가된 MT5 내장 MCP는 **terminal(계좌·주문·차트), marketdata(시세·호가), metaeditor(전략 작성·컴파일)** 3개 서버를 노출한다([MetaTrader 5 공식 문서](https://www.metatrader5.com/en/terminal/help/mcp_and_ai/capabilities)).
- RoboForex의 12월 16~17일 Build 6410 실측에서는 외부 에이전트가 자연어 지시만으로 차트를 열고, 전략 테스터(`tester_run_backtest`)를 호출해 **1년치 MACD Sample 백테스트를 3초 만에 완료**했다.
- 주문 전송 전 유효성을 먼저 점검하는 사전 검증 도구(`trade_check_market_order`)도 지원해, 에이전트가 잘못된 로트나 마진 부족 주문을 무작정 쏘는 사고를 줄여준다([Finance Magnates](https://www.financemagnates.com/forex/technology/ai-agents-in-metatrader-5-can-now-check-a-trade-before-it-is-sent/)).

## 연결 전 반드시 밟아야 할 3단계 잠금 수칙
가이드가 가장 앞단에 배치한 원칙은 의외로 단순하지만 실무에서 놓치기 쉬운 **물리적 잠금**이다.
1. **데모 계좌 + 이중 차단:** 반드시 데모 계좌로 로그인한 뒤 `Tools → Options → AI Assistant`에서 **Trading을 Disabled**로 바꾸고, 상단 **Algo Trading 버튼도 OFF**로 꺼둔다.
2. **설정 복사 후 재시작:** `Tools → Options → MCP`의 연결 설정만 외부 에이전트(Claude Code·Codex)에 복사하고 에이전트를 재시작한다.
3. **읽기 → 백테스트 → 검증 순서:** 첫 프롬프트는 반드시 시세·계좌 조회 같은 **읽기 전용 요청**으로 연결을 확인한 뒤, 백테스트와 MQL5 코드 수정으로 단계적으로 넘어간다.

## 왜 챙겨야 하나
- 별도 Python 브리지나 비공식 래퍼를 덕지덕지 붙이던 시절과 달리, 이제는 MT5 터미널 자체가 공식 MCP 서버가 됐다. 다만 편해진 만큼 **프롬프트 한 줄이 실계좌 주문으로 이어질 위험**도 가까워졌으므로, 실전 운용 계좌와 리서치·백테스트용 MCP 터미널을 완전히 분리하는 습관이 기본 전제가 되어야 한다.
