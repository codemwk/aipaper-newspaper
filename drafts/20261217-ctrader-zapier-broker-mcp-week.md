---
title: "AI 트레이딩: cTrader가 Zapier에 붙었다 — 체결·신규 포지션을 신호로 매매일지·알림 자동화, ChatGPT·Claude에 “이런 흐름 만들어 줘”라고 말로 설계. 단 주문은 못 낸다. 이번 주 브로커들의 ‘AI 권한’ 조정 정리"
date: 2026-12-17T07:00:00+09:00
category: "AI 트레이딩"
slug: "ctrader-zapier-broker-mcp-week"
summary: "cTrader 개발사 Spotware가 12/15(현지) Zapier 연동을 열었다. 트리거 3개(주문 체결, 신규 대기 주문, 신규 포지션)와 조회 4개(잔고·에쿼티·가용 증거금, 보유 포지션, 심볼 검색, 현재 호가)로 매매일지 기록·알림을 노코드로 만든다. ChatGPT·Claude도 Zapier MCP 서버를 통해 같은 읽기 전용 도구를 쓰고, 대화창에서 설계한 워크플로는 채팅을 닫아도 계속 돈다. 이 커넥터는 주문 생성·수정·청산이 불가능하다(cTrader 자체 MCP는 매매 가능). 같은 주 AgentBroker Index 기록: Scalable Capital은 MCP 주문마다 앱 2FA 확인을 명시해 ‘초안 전용’으로 재분류, Gemini 연결 가이드 추가 / eToro는 Claude 커넥터 디렉터리 등록, ChatGPT는 데스크톱 커스텀 MCP로 바뀌며 일부 사용자 매매 불가 경고 / Coinbase는 헤드리스 서버용 로컬 MCP 문서화."
---

## 한줄 요약
에이전트에게 ‘주문 버튼’을 주는 대신, **내 매매 기록을 자동으로 받아 적고 알려주는 비서**부터 붙이는 길이 열렸다([TradeInformer, 12/16](https://tradeinformer.com/tech-news/ctrader-zapier-no-code-integration)).

## cTrader × Zapier, 무엇이 되나
| 구분 | 내용 |
|---|---|
| 트리거(3) | 주문 체결 · 신규 대기 주문 · 신규 포지션 |
| 조회(4) | 잔고·에쿼티·가용 증거금 · 보유 포지션(전체/심볼별) · 심볼 검색 · 현재 매수·매도 호가 |
| 불가 | 주문 생성·수정, 포지션 청산 |
| 연결 | Zapier 앱 1만 개+ (스프레드시트, 노션, 슬랙, 텔레그램 등) |
- **활용 예(기사에 나온 것):** 체결 트리거를 ‘청산 거래만’ 걸러 매매일지에 기록 / 신규 포지션 트리거로 알림 발송.
- **말로 설계:** ChatGPT·Claude가 **Zapier MCP 서버**로 같은 읽기 전용 도구에 접근. “청산될 때마다 시트에 손익 적고 텔레그램으로 알려줘”를 대화로 만들고, 게시한 워크플로는 채팅을 닫아도 계속 돈다.
- 브로커 입장: 연동을 하나하나 만들 필요 없이 cTrader를 쓰는 모든 브로커가 혜택. 참고로 Spotware의 **자체 cTrader MCP 서버**(5월 출시, Web·Windows)는 에이전트 매매까지 가능하다.

## 같은 주, 브로커들의 ‘AI 권한’ 조정(AgentBroker Index 12/14 기록)
- **Scalable Capital:** MCP로 낸 주문은 비용·경고 확인 후 별도 단계에서 확정, 그리고 **앱에서 2FA로 한 번 더** 확인해야 한다고 도움말에 명시 → 트래커가 ‘초안 전용’으로 재분류. Gemini 웹 연결 가이드도 추가.
- **eToro:** Claude는 기본 커넥터 디렉터리에서 바로 연결, ChatGPT는 데스크톱에서 커스텀 MCP 서버로 추가하는 방식으로 변경 — eToro는 ChatGPT 경유 매매가 일부 사용자에게 안 될 수 있다고 경고.
- **Coinbase:** 헤드리스 서버·터미널용 로컬 MCP(stdio) 문서화. 미국 외 대상 계정의 Deribit 옵션은 조회만 가능.
- **cTrader:** 도움말에 ChatGPT·Codex용 **읽기 전용** 플러그인(주문서 링크만 생성) 명시.

## 왜 중요한가
- 흐름이 분명하다: 브로커들은 AI에게 **읽기 → 초안 → (2FA) 확정**의 단계를 나누고 있다. 12/16호의 MetroTrade(읽기 전용) vs Alpaca(실주문)와 같은 스펙트럼이다.
- 자동매매를 돌리는 입장에서 cTrader×Zapier 같은 **읽기 전용 이벤트 파이프**는 위험 없이 붙일 수 있는 가장 실용적인 층이다. 체결 로그·증거금 감시·알림은 에이전트에게 맡기고, 주문 권한은 기존 엔진에만 두는 분리가 가능해진다. 지난번 저장하신 MT5 안전장치(RiskGate 등)와 같은 맥락이다.

출처: [TradeInformer — cTrader × Zapier](https://tradeinformer.com/tech-news/ctrader-zapier-no-code-integration) · [AgentBroker Index 변경 기록](https://agentbrokerindex.com/changelog/)
