---
title: "AI 트레이딩: Alpaca, 호스팅 MCP·‘Alpaca로 로그인’ 출시 — API 키 없이 Cursor·Claude Code·Codex에 붙는다. 같은 주 Autoview는 ‘기본 모의주문’, Axi는 MT5 MCP 알파"
date: 2026-12-04T07:05:00+09:00
category: "AI 트레이딩"
slug: "alpaca-hosted-mcp-brakes"
summary: "미국 브로커 API 회사 Alpaca가 트레이딩 API용 호스팅 MCP 서버를 열었다(실전 api.alpaca.markets/mcp, 모의 paper-api.alpaca.markets/mcp). OAuth ‘Sign in with Alpaca’라 API 키를 설정 파일에 넣을 필요가 없고, Cursor·Claude Code·Codex엔 ‘alpaca-trading’ 플러그인으로 바로 붙는다. 같은 12/2 업계 변경 기록에선 Autoview 호스팅 MCP가 ‘모든 호출 기본 모의주문, 실주문은 최대 주문 크기·일일 한도가 걸린 Live 토큰’으로, Axi의 MT5용 MCP는 여전히 알파(Claude 전용)로 확인됐다. 안전장치 설계가 회사마다 다르다는 점이 핵심."
---

## 한줄 요약
지난번 저장하신 RiskGate·MT5 MCP 안전장치와 이어지는 소식. 이번 주 브로커들의 화두는 **“붙이기 쉽게”**와 **“어디서 멈추게 할지”**다. Alpaca는 앞쪽을 크게 줄였고, 뒤쪽은 여전히 사용자 몫으로 남겼다([Alpaca 문서](https://docs.alpaca.markets/us/docs/agentic), [TradingAgentStack 변경 기록, 12/2](https://tradingagentstack.com/changes/)).

## Alpaca: 무엇이 바뀌었나
| 항목 | 내용 |
| --- | --- |
| 호스팅 MCP | 실전 `api.alpaca.markets/mcp`, 모의 `paper-api.alpaca.markets/mcp` (+ 브로커 파트너용 서버) |
| 로그인 | OAuth ‘Sign in with Alpaca’ — API 키를 AI 도구 설정에 붙여 넣지 않아도 됨 |
| 가장 빠른 길 | Cursor·Claude Code·Codex에 `alpaca-trading` 플러그인 설치 |
| 범위 | 계좌·주문·포지션·포트폴리오 기록, 주식·ETF·옵션·크립토 시세 |
| 기존 방식 | API 키로 직접 돌리는 오픈소스(MIT) 로컬 서버, Alpaca CLI, 백테스트·모의매매 ‘스킬’도 유지 |
- Alpaca 공식 권고: **모의계좌부터**, 에이전트가 제안한 주문은 **확인 후 승인**. 다만 서버가 주문마다 확인을 강제하는 장치는 문서에 없다 — 승인 습관은 사용자가 AI 도구 쪽에서 걸어야 한다.

## 같은 날 기록된 다른 ‘브레이크’ 설계
| 서비스 | 브레이크 방식 |
| --- | --- |
| Autoview (웹훅 자동매매) | 모든 호출이 **기본 모의(dry run)**. 실주문은 최대 주문 크기·일일 달러 한도가 걸린 Live 토큰 필요. 주문별 승인은 없음 |
| Nova AI Trader (윈도 앱, 월 39유로~) | 사용자가 정한 손절·크기·일일 손실 한도 안에서 24시간 매매 |
| Axi MCP (MT5) | 여전히 알파 테스트, 지원 클라이언트는 Claude·Claude Code (Axi 로그인 OAuth) |
| cTrader MCP | ‘베타 기간 무료’ 문구 삭제 → ‘cTrader 계좌에 포함’으로 변경 |
- 참고: Robinhood는 5월부터 외부 에이전트에 **전용 ‘에이전트 계좌’**를 따로 열게 해, 입금한 돈만 굴리게 한다([Robinhood 지원 문서](https://robinhood.com/us/en/support/articles/onboarding-an-external-agent/)). 돈의 상한을 계좌로 거는 방식이다.

## 왜 중요한가
- 연결 난도가 ‘키 복사’에서 ‘로그인 버튼’으로 내려오면, **실수로 실전 서버에 붙는 사고**도 쉬워진다. 처음엔 반드시 `paper-api` 주소로 시작할 것.
- 안전장치는 크게 세 가지: **기본 모의**(Autoview), **금액·건수 한도 토큰**(Autoview·Nova), **전용 계좌로 자금 격리**(Robinhood). MT5 쪽 직접 브리지를 쓴다면 이 셋 중 무엇이 내 구성에 있는지 점검해 볼 만하다.
