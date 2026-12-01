---
title: "AI 트레이딩: AI에게 계좌를 연결할 때 붙는 ‘브레이크’ 3종 — 로그인 연결은 읽기 전용(Bitpanda), 주문마다 앱 2FA 승인(Scalable), 에이전트가 못 끄는 서버쪽 한도(Coinbase)"
date: 2026-12-02T07:05:00+09:00
category: "AI 트레이딩"
slug: "agent-broker-brakes"
summary: "증권사·거래소의 AI 에이전트 연결(MCP)이 늘면서 안전장치 설계가 갈리고 있다. Bitpanda는 ChatGPT·Claude에서 계정 로그인만으로 붙는 경로를 열었지만 이 경로는 읽기 전용이다. Scalable Capital은 ‘전체 권한’에서도 AI가 주문 미리보기만 만들고, 사람이 별도로 확인한 뒤 앱에서 2FA로 다시 승인해야 체결된다(11/30 Grok 커넥터 목록 등재). Coinbase는 1회 최대 금액·24시간 거래 한도·손실률 자동정지를 에이전트가 아닌 자사 서버에서 강제한다. MT5의 AI 비서도 ‘거래 허용/확인 필요/거래 금지’ 3단계를 둔다."
---

## 한줄 요약
에이전트 매매의 진짜 질문은 “AI가 얼마나 똑똑한가”가 아니라 **“AI가 실수하면 어디서 멈추나”**다. 이번 주 업데이트를 보면 답이 세 갈래로 정리된다([AgentBroker Index 변경 기록](https://agentbrokerindex.com/changelog/)).

## 브레이크 3종
| 방식 | 사례 | 어떻게 막나 |
| --- | --- | --- |
| **읽기 전용 경로 분리** | Bitpanda | ChatGPT·Claude 안에서 Bitpanda 계정으로 로그인하면 API 키 없이 연결된다. 대신 잔고·보유·수익률·거래내역·시세 **조회만** 가능, 매매·송금 불가. 매매하려면 거래 권한 API 키를 따로 줘야 한다([Bitpanda 문서](https://docs.bitpanda.com/ai-assistants-374719m0)) |
| **주문마다 사람 2단 승인** | Scalable Capital (독일) | ‘전체 권한’에서도 AI는 **주문 미리보기**만 만든다. 사람이 비용·경고를 보고 별도로 확인한 뒤, **Scalable 앱에서 2FA로 한 번 더 승인**해야 체결. 입출금은 웹·앱에서만([Scalable FAQ](https://help.scalable.capital/en/agentic-investing-aac939f8/how-are-orders-approved-and-protected-when-using-scalabl-d16595b5)). 11/30 Grok 커넥터 목록에 올라 서버 주소 입력 없이 연결된다 |
| **서버쪽 한도** | Coinbase | 1회 최대 금액(예: 100달러), 24시간 거래 총액 한도(예: 1,000달러), 포트폴리오가 설정 비율(예: 5%) 넘게 떨어지면 **에이전트 주문 자동 정지**. 설정은 비밀번호·2FA로 보호된 Coinbase 계정에 있어 **에이전트가 스스로 못 바꾼다**([Coinbase, 11/11 발표](https://www.coinbase.com/blog/agent-controls)) |

## MT5 쪽은?
- MetaTrader 5의 AI 비서는 옵션에서 **거래 허용 / 확인 필요 / 거래 금지**를 고르고 웹·셸 접근도 제한할 수 있다([MT5 도움말](https://www.metatrader5.com/en/terminal/help/mcp_and_ai/configuration)).
- 하지만 브로커 입장에선 아직 **‘AI가 낸 주문’ 표시가 따로 없다.** MT5는 데스크톱·모바일·웹·EA 출처는 보여 주지만, 일부 오픈소스 MT5 연결은 알고리즘 거래를 켜야 해서 EA 주문처럼 찍힌다([Trading Technology, 11/12](https://tradingtechnology.org/news/trading-platforms-add-ai-links-for-live-retail-fx-accounts)). 문제가 생겨도 서버 로그가 없으면 “AI가 뭘 시켰는지” 증명이 어렵다.

## 왜 중요한가
- 지난번 저장하신 **RiskGate·MT5 MCP 안전장치 소식과 이어지는** 흐름이다. 업계 표준이 ‘AI가 확인을 요청한다’(에이전트 안의 약속)에서 **‘거래소 서버가 거부한다’(에이전트 밖의 강제)**로 옮겨 가고 있다.
- 실전 체크: 바이비트·바이낸스처럼 이런 에이전트 한도 기능이 없는 곳에 AI를 붙인다면, **전용 서브계정 + 출금 권한 없는 API 키 + IP 제한 + 작은 잔고**로 서버쪽 한도를 흉내 내는 게 현실적이다. 그리고 에이전트의 모든 주문 요청을 내 쪽에서 로그로 남겨 둘 것.
