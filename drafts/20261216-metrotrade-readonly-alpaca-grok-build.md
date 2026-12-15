---
title: "AI 트레이딩: 같은 날 정반대 설계 둘 — 선물 브로커 MetroTrade는 Claude·ChatGPT에 ‘읽기 전용’만 열고, Alpaca는 Grok Build 채팅창에서 ‘실계좌 주문’까지. 모의·실전 MCP를 따로 둔 이유"
date: 2026-12-16T07:00:00+09:00
category: "AI 트레이딩"
slug: "metrotrade-readonly-alpaca-grok-build"
summary: "12/15 미국 선물 브로커 MetroTrade가 MetroTrade MCP를 내놨다. 모의·실계좌의 계좌 목록, 거래 내역, 잔고, 보유 포지션, 대기 주문을 Claude·ChatGPT에서 평문으로 묻게 해주지만 주문·수정·취소·자금 이동은 불가능한 ‘읽기 전용’이다. 같은 날 Alpaca는 Grok Build용 Alpaca Trading API 플러그인을 공개했다. 브라우저 OAuth로 로그인하면 모의(alpaca-trading-paper)와 실전(alpaca-trading) 두 호스팅 MCP가 생기고, 둘 다 주문까지 낼 수 있다. Alpaca는 ‘주문 접수 ≠ 체결’, ‘어느 MCP가 답했는지 확인하라’를 반복 강조한다. 브로커들이 AI 연결을 ‘조회형’과 ‘실행형’으로 나눠 설계하기 시작했다."
---

## 한줄 요약
AI에 계좌를 붙이는 방식이 **“보기만”과 “주문까지”로 갈렸다.** 하루에 둘 다 나왔다.

- 지난번 저장하신 MT5 에이전트 안전 레이어(RiskGate·mt5-trading-mcp)와 이어지는 소식입니다 — 어제 Axi(확인 후 주문)에 이어 ‘권한 범위’ 설계의 양 끝이 나왔다.

## MetroTrade MCP — 일지·복기 전용
| 항목 | 내용 |
|---|---|
| 연결 대상 | Claude, ChatGPT(커스텀 커넥터/커스텀 MCP 서버, OAuth) |
| 보이는 것 | 계좌 목록·유형, 거래 내역, 잔고, 보유 포지션, 대기 주문 — 모의·실계좌 모두 |
| 못 하는 것 | **주문·수정·취소, 자금 이동 전부 불가** |
| 설정 | 클라이언트 포털에서 커넥터 URL 복사 → AI 앱에 추가 → MetroTrade 로그인 후 ‘허용’ |
| 해제 | 포털 ‘연결된 앱’ 또는 AI 앱 설정. 단, **이미 대화에 넘어간 데이터는 지워지지 않는다** |
| 기록 | MetroTrade가 MCP 활동을 로그로 남김 |
- 회사가 제안하는 쓰임: “지난주 MES 거래 보여줘”, “이번 달 NQ 몇 번 거래했지?”, “11월 평균 보유 시간은?” → **주간 복기, 매매일지, 외출 중 포지션 확인, 모의 연습 복기.**

## Alpaca × Grok Build — 코드 옆에서 실주문
- Grok Build(구 Cursor) 마켓플레이스에서 **Alpaca Trading API 플러그인** 설치 → 브라우저 OAuth 한 번. `.env`에 API 키를 붙여넣을 필요가 없다.
- 플러그인 안에 **호스팅 MCP 두 개**: `alpaca-trading-paper`(모의), `alpaca-trading`(실전). 둘 다 잔고·포지션 조회, 시세, **주문 제출** 가능. 볼 수 있는 시세 범위는 내 계좌의 데이터 구독에 따라 다르다.
- Alpaca 가이드의 핵심 경고:
- **주문 접수는 체결이 아니다.** 주문 ID와 상태를 받은 뒤 체결 수량·평균가를 다시 조회하라.
- **모의와 실전 도구는 채팅에서 비슷하게 보인다.** 어느 MCP가 답했는지 반드시 확인.
- 계좌·잔고가 대시보드와 다르면, **주문으로 테스트하지 말 것.**
- 모의 체결은 시장 충격·지연 슬리피지·호가 대기열·규제 수수료를 반영하지 않는다.

## 비교: 권한 설계의 스펙트럼
| | MetroTrade | Axi(12/15호) | Alpaca × Grok Build |
|---|---|---|---|
| 주문 | 불가 | 준비 후 사용자 확인 | 가능(모의·실전 분리) |
| 강점 | 사고 가능성 0, 복기에 집중 | 단계별 에이전트 분업 | 전략 코드와 실행이 한 창 |
| 주의 | 데이터가 AI 제공사 정책 아래로 | ‘항상 허용’ 버튼 | 모의/실전 혼동, 접수≠체결 |

## 내 시스템에 적용한다면
- AI가 쓰는 연결은 **기본 읽기 전용**, 실행은 별도 경로(사람 확인 또는 규칙 엔진)로 — MetroTrade 방식이 가장 안전한 기본값이다.
- 실행형을 쓴다면 Alpaca처럼 **모의와 실전을 물리적으로 다른 서버/키로** 나누고, 응답에 계좌 종류를 항상 표시하게 하는 것이 최소 조건.

출처: [MetroTrade MCP](https://www.metrotrade.com/platform/mcp/) · [Finance Magnates(12/15)](https://www.financemagnates.com/forex/brokers/exclusive-metrotrade-clients-can-now-ask-claude-and-chatgpt-about-their-futures-trades/) · [Alpaca 블로그(12/15)](https://alpaca.markets/blog/alpaca-trading-api-plugin-grok-build/)
