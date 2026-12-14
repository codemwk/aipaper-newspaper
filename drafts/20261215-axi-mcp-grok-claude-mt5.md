---
title: "AI 트레이딩: 브로커 Axi, MT5 계좌를 Grok·Claude에 연결 — ‘감시 에이전트 → 계획 에이전트 → 주문 준비 에이전트’, 마지막 체결은 사람이 확인. 함정은 ‘항상 허용’ 버튼"
date: 2026-12-15T07:00:00+09:00
category: "AI 트레이딩"
slug: "axi-mcp-grok-claude-mt5"
summary: "호주 FX·CFD 브로커 Axi가 12/14 자사 MCP 연결을 Grok과 Claude에 열었다. 고객은 MT5·ATP 계좌의 실시간 호가, 미체결·대기 주문, 과거 시세, 거래 내역을 AI에 넘겨 ‘시장 감시 → 매매 계획 → 주문 준비’ 에이전트를 나눠 돌릴 수 있고, 계좌에 영향을 주는 동작은 고객이 명시적으로 확인해야 실행된다. 12/4호에서 ‘Claude 전용 알파’로 소개했던 그 연결이 Grok까지 넓어진 것. 다만 외부 비교 자료에 따르면 거래 도구에 ‘항상 허용’을 누르면 개별 승인 없이 주문이 나갈 수 있다 — 안전장치의 최종 스위치는 결국 사용자 손에 있다."
---

## 한줄 요약
MT5 계좌를 AI에 붙이는 일이 **브로커 공식 기능**이 됐다. 이번엔 Claude에 더해 **Grok**까지([GlobeNewswire 보도자료, 12/14](https://www.globenewswire.com/news-release/2026/12/14/3420939/0/en/axi-connects-client-trading-accounts-to-grok-and-claude-putting-ai-agents-to-work-on-real-market-data.html)).

- 지난번 저장하신 MT5 에이전트 안전 레이어(RiskGate·mt5-trading-mcp)와 이어지는 소식입니다.

## 무엇이 열렸나
- **연결 대상:** Axi의 MT5·ATP(자체 플랫폼) 계좌 → Grok, Claude. 고객 승인 기반 인증.
- **넘겨주는 데이터:** 실시간 호가, 미체결·대기 주문, 과거 가격 데이터, 거래 내역. 스크린샷이나 숫자 복붙이 필요 없어진다.
- **회사가 제안하는 분업:**
  - **Grok** — X·웹 실시간 정보와 묶어 ‘미리 정한 조건이 오면 알려 주는’ 감시 에이전트, 신호를 진입가·손절·포지션 크기로 정리하는 계획 에이전트.
  - **Claude** — 과거 캔들로 ‘말로 쓴 전략’을 여러 시장 구간에 대보는 리서치·검증.
  - **실행 에이전트** — 주문을 *준비*만 하고, 고객이 검토·확인해야 실제로 나간다.

## 안전장치, 어디까지인가
| 항목 | 내용 |
|---|---|
| 기본 원칙 | 계좌에 영향 주는 모든 동작은 명시적 확인 후 실행(회사 발표) |
| 거래 가능 계좌 | MT5만(MT4·Axi 플랫폼 계좌는 조회 전용) — [외부 비교표](https://tradingagentstack.com/broker-mcp-safety-controls/) |
| 출금·이체 | 불가 |
| 함정 | 거래 도구에 **‘항상 허용(Always allow)’**을 켜면 이후 주문이 개별 승인 없이 실행될 수 있다고 Axi 도움말이 경고(같은 비교표 인용) |

## 맥락: MT5 쪽도 같은 방향
- MetaQuotes는 12/3 MT5 빌드 6380에서 AI 비서용 MCP 도구를 40개 넘게 추가했다(12/5호). 그중엔 **실제 주문을 보내지 않고 증거금·손익을 미리 계산**하는 점검 도구도 있다. 플랫폼은 “미리 계산”, 브로커는 “사람 확인”을 기본값으로 깔고 있는 셈.
- 남은 빈칸은 사용자 쪽 설정이다. 편하다고 ‘항상 허용’을 누르는 순간, 그 두 겹의 안전장치는 사실상 하나로 줄어든다.

## 실전 체크리스트
- 처음엔 **데모 계좌**로 연결하고, 거래 도구는 끝까지 ‘매번 확인’으로 둔다.
- 감시·계획 에이전트(읽기)와 실행 에이전트(쓰기)는 **다른 대화/다른 권한**으로 분리한다.
- 프롭 펌 계좌처럼 일일 손실 한도가 있는 계좌라면, AI가 준비한 주문의 **증거금·손절 거리**를 MT5 점검 도구로 먼저 계산해 보고 확인 버튼을 누른다.

## 출처
- [GlobeNewswire — Axi Connects Client Trading Accounts to Grok and Claude (12/14)](https://www.globenewswire.com/news-release/2026/12/14/3420939/0/en/axi-connects-client-trading-accounts-to-grok-and-claude-putting-ai-agents-to-work-on-real-market-data.html)
- [Trading Agent Stack — Safety controls of broker MCP servers compared](https://tradingagentstack.com/broker-mcp-safety-controls/)
- [MetaTrader 5 Build 6380 릴리스 노트 (12/3)](https://www.metatrader5.com/en/releasenotes/terminal/2492)
