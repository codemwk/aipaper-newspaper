---
title: "AI 트레이딩: 북유럽 증권 플랫폼 Nordnet, MCP로 ‘AI 자율 주식 매매’ 베타 — 기본은 읽기 전용, 매매를 켜면 ‘주문마다 승인’ 또는 ‘자율 매매’ 중 선택. 처음엔 주식만, 내년 초 확대"
date: 2026-12-18T07:00:00+09:00
category: "AI 트레이딩"
slug: "nordnet-mcp-autonomous-trading-beta"
summary: "스웨덴 Nordnet이 12/17 MCP 기반 연결 ‘Nordnet MCP’ 베타를 시작했다. 고객이 Claude·ChatGPT·Gemini 같은 자기 AI 도구를 Nordnet 계좌에 직접 연결해 보유 종목·거래 내역·섹터/지역 비중을 조회하고, 원하면 주식 주문까지 낼 수 있다. 기본값은 읽기 전용이고, 매매 기능은 따로 켜야 하며 ‘주문마다 수동 승인’과 ‘자율 매매’ 두 설정이 있다. 두 경우 모두 AI는 고객의 지시와 정해진 보안 틀 안에서 움직인다고 회사는 밝혔다. 처음엔 일부 북유럽 고객만 초대하고, 내년 초 확대 예정. 초기엔 주식만, 이후 ETF·펀드로 넓힌다. 참여 희망은 mcp.beta@nordnet.se로 등록. Nordnet은 북유럽 최초라고 주장."
---

## 한줄 요약
AI 트레이딩 연결의 설계가 점점 비슷해지고 있다: **기본은 읽기, 주문은 켜야 열리고, 열어도 ‘매번 승인’과 ‘자율’을 고르게 한다**([Nordnet 보도자료, 12/17](https://nordnetab.com/press_release/nordnet-first-in-the-nordics-to-enable-autonomous-stock-trading-via-ai-starts-beta-test-with-customers)).

## 무엇이 열렸나
| 항목 | 내용 |
|---|---|
| 연결 방식 | 오픈 표준 **MCP**(Model Context Protocol)로 고객의 AI 도구 ↔ Nordnet 계좌 |
| 지원 AI | Anthropic, Google, OpenAI 서비스(Claude·ChatGPT 등) |
| 기본 권한 | **읽기 전용** — 보유 종목, 거래 내역, 섹터·지역 비중 등 조회 |
| 매매 권한 | 별도로 켜야 함. ① **주문마다 수동 승인** ② **자율 매매** |
| 대상 상품 | 처음엔 **주식만**, 이후 ETF·뮤추얼펀드 |
| 공개 범위 | 일부 북유럽 고객 대상 베타 → **내년 초** 더 넓게 |

- CEO 라스무스 예르보리(Rasmus Järborg)는 “AI가 주식 거래의 다음 큰 인터페이스가 될 잠재력이 있다”며, 고객이 이미 쓰는 도구 안에서 만나게 하겠다고 말했다.
- 베타는 고객이 개발팀과 직접 소통하며 **실제 환경**에서 시험하는 방식으로 운영된다.

## 권한 구조로 읽기
- **읽기가 기본값**이라는 점이 핵심이다. 연결했다고 바로 주문이 나가지 않는다.
- 매매를 켜더라도 **‘주문마다 승인’과 ‘자율’이 나뉘어** 있다. 12/16호 MetroTrade(읽기 전용) vs Alpaca(실주문 허용), 12/17호 cTrader×Zapier(주문 불가)에서 본 ‘AI 권한 단계 나누기’와 같은 흐름이다.
- 다만 보도자료는 ‘정해진 보안 틀(security frameworks)’이 구체적으로 무엇인지(금액 한도, 종목 제한 등)는 밝히지 않았다. 베타 결과가 나와야 판단할 수 있다.

## 왜 중요한가
- 브로커가 직접 ‘자율 매매’라는 단어를 전면에 내세운 사례다. 개인 투자자용 증권사까지 AI 에이전트 연결을 **공식 기능**으로 내놓기 시작했다는 신호다.
- 자동매매를 운영하는 입장에선, 브로커 공식 MCP가 **읽기 전용 모니터링 통로**로는 안전하고, 주문 권한은 기존 엔진·리스크 규칙에 남겨 두는 분리가 여전히 현실적이다.

출처: [Nordnet 보도자료(12/17)](https://nordnetab.com/press_release/nordnet-first-in-the-nordics-to-enable-autonomous-stock-trading-via-ai-starts-beta-test-with-customers)
