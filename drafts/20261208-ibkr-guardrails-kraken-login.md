---
title: "AI 트레이딩: IBKR ‘자율 매매’에 예고했던 서버측 가드레일 3종이 붙었다 — 주문 최대금액·시간당 주문 수·최소 잔고. 자격은 ‘승인 매매 10건’ 대신 12문항 퀴즈로도. Kraken은 ‘출금 불가·90일 만료’ 키를 브라우저 로그인으로 발급"
date: 2026-12-08T07:15:00+09:00
category: "AI 트레이딩"
slug: "ibkr-guardrails-kraken-login"
summary: "10/21 출시 때 ‘예고’였던 Interactive Brokers 자율 매매 가드레일이 현재 FAQ에 구체적으로 올라왔다. AI Partition마다 주문 1건 최대금액, 시간당 주문·정정 횟수, 최소 순자산(NLV) 하한을 걸 수 있고, IBKR 시스템이 모든 AI 주문에 강제한다(AI가 무시 불가). 셋 다 선택 사항이라 비워두면 무제한. 자격은 2주간 검토·승인 매매 10건 외에 ‘자율 매매 지식 점검’ 퀴즈로도 얻을 수 있게 됐다(12/7 AgentBroker Index). 같은 날 Kraken CLI는 브라우저 승인으로 출금 권한 없는 90일 만료 키를 만드는 kraken auth login을 문서화했다."
---

## 한줄 요약
에이전트에게 실제 돈을 맡길 때 핵심은 **“AI에게 하지 말라고 말하는 것”이 아니라 “브로커 서버가 막는 것”**이다. IBKR이 그 장치를 숫자로 걸 수 있게 했다.

## IBKR 자율 매매: 지금 걸 수 있는 3가지 (FAQ, 12/8 확인)
- **최대 주문 금액:** 이보다 큰 AI 주문·정정은 거부. **청산 주문에도 적용**되니 너무 낮게 잡으면 큰 포지션을 못 닫을 수 있다.
- **주문 속도 제한:** 시간당 주문+정정 횟수 상한(예: 5회면 신규 2+정정 3에서 끝). 도달하면 **청산만 가능**, 첫 주문 1시간 뒤 다시 풀림. 사용자의 수동 주문엔 적용 안 됨.
- **최소 순자산(NLV) 하한:** 파티션 가치가 이 아래로 떨어지면 AI는 **청산 주문만**. 회복되면 자동 해제.
- 세 가지 모두 **IBKR 시스템이 강제**하며 “AI에게 주는 지시가 아니므로 AI가 무시할 수 없다.” 막히면 AI에게 어떤 가드레일 때문인지 알려준다. 다만 **모두 선택 사항 — 비워두면 한도 없음**([IBKR FAQ](https://www.interactivebrokers.com/support/faq/content/connecting-ibkr-account-ai-platform-1437187133)).
- 변하지 않은 틀: 현금 전용 AI Partition(신용·공매도 불가), 자기자본 10%·최소 1,000·평생 최대 25,000달러, 주식·주식/지수/ETF 옵션만, 개인 비신용 계좌만.

## 자격 조건 완화
- 기존: 2주간 검토·승인 모드로 3일 이상에 걸쳐 10건 매매.
- 추가: **‘자율 매매 지식 점검’ 퀴즈** 통과로 대체 가능. AgentBroker Index는 12문항이라고 12/7 기록했다([AgentBroker Index 변경 로그](https://agentbrokerindex.com/changelog/)).

## Kraken: 키를 직접 복사하지 않는 로그인
- `kraken auth login`을 터미널에서 실행하면 **Kraken 페이지에서 승인** → 출금 권한 없는 제한 키가 저장되고, MCP 서버(kraken-mcp)는 그 키를 그대로 읽는다. MCP 서버가 로그인을 대신 할 수는 없다([Kraken MCP 문서](https://docs.kraken.com/home/mcp)). 키 만료는 최대 90일(Kraken CLI 문서·AgentBroker Index).
- 위험한 도구(주문 등)는 기본적으로 호출마다 사람 확인을 거친다. `--allow-dangerous`는 이 확인을 끄는 옵션이라 의도할 때만.

> 지난번 저장하신 MT5·RiskGate(에이전트 매매 안전장치)와 이어지는 소식 — MT5 6380의 ‘보내기 전 점검’이 클라이언트 쪽이라면, IBKR은 **브로커 서버 쪽 하드 리밋**이다.

## 왜 중요한가
- 자동매매 엔진을 직접 돌리는 입장에서 IBKR 가드레일은 익숙한 구조다: **주문 크기 상한, 레이트 리밋, 계좌 손실 하한 시 ‘청산만’ 모드**. 차이는 그걸 사용자 코드가 아니라 브로커가 강제한다는 점 — 에이전트가 폭주하거나 프롬프트가 오염돼도 뚫리지 않는다.
- 체크리스트: 가드레일을 **비워두지 말 것**, 최대 주문 금액은 ‘가장 큰 청산 주문’보다 크게, 최소 NLV는 감당 가능한 손실선에.

## 출처
- [IBKR FAQ — Connecting Your IBKR Account to an AI Platform](https://www.interactivebrokers.com/support/faq/content/connecting-ibkr-account-ai-platform-1437187133)
- [AgentBroker Index 변경 로그 (12/7 항목)](https://agentbrokerindex.com/changelog/)
- [Kraken MCP 문서](https://docs.kraken.com/home/mcp)
