---
title: "AI 트레이딩: FM 서밋 패널 “LLM은 아직 실시간 주문에 이르다” — MT5 MCP는 전략 개발·백테스트 보조로, 책임은 브로커와 이용자 모두에게"
date: 2026-12-29T07:00:00+09:00
category: "AI 트레이딩"
slug: "fm-summit-ai-trading-mcp-mt5-oversight"
summary: "Finance Magnates 서밋에서 MetaQuotes 등 업계 관계자들이 AI 트레이딩의 현재 쓰임과 위험을 논의했다. 초기에는 MCP를 읽기 전용으로 제한하자는 의견과 함께 토큰 비용, 사고 발생 시 책임 문제가 제기됐다."
---

## 한줄 요약
지난번 저장하신 **MT5 MCP 브리지**와 이어지는 소식이다. 12월 29일 03시 23분(KST) Finance Magnates가 전한 FM 서밋 패널 ‘AI & Trading in 2027’에서 브로커·기술 업체 관계자들은 LLM이 실시간 주문 실행에는 아직 부족하지만 백테스트, 거래 분석, 사기 조사에는 쓸 수 있다고 평가했다([Finance Magnates](https://www.financemagnates.com/forex/2027-will-be-the-year-of-the-information-security-officer-ai-trading-tools-face-questions-at-fm-summit/)).

## 지금 쓸 만한 곳
- **MCP 권한:** MCP는 LLM을 거래 플랫폼에 연결해 시세 조회, 포지션 분석, 도구 조작을 가능하게 한다. 패널은 LLM의 결과가 항상 같지 않다는 점을 들어 처음에는 읽기 전용으로 제한할지 논의했다.
- **MetaTrader 5:** MetaQuotes의 Christoforos Theodoulou CBO는 MT5가 거래 작업, 자동매매 전략 개발, 시장 데이터 접근에 각각 별도의 MCP 기능을 제공한다고 설명했다. 그는 MCP를 거래 플랫폼을 대체하는 것이 아니라 보완하는 수단으로 봤다.
- **EA 제작:** Devexperts의 Jon Light는 가까운 시일 내에는 AI로 트레이딩 봇과 EA를 만드는 데 더 큰 가치가 있다고 말했다. 다만 바이브 코딩으로 만든 결과물은 금융 수준의 기술이 아니므로 보안·성능 검증을 거쳐야 한다고 경고했다.

## 비용과 책임
브로커는 토큰 비용을 떠안을지, 고객에게 더 받을지, 사용자가 자신의 API 키를 연결하게 할지 결정해야 한다. 사고가 났을 때 트레이더, 브로커, 소프트웨어 업체, 모델 제공사 중 누가 책임지는지도 쟁점이었다. ACI UK의 Hugh Whelan은 기업이 에이전트를 식별하고 고위 경영진에게 책임을 부여하며 성능을 시험해야 한다고 했다. 사람의 감독은 모든 행동을 일일이 승인하는 것만을 뜻하지 않고, 에이전트가 제대로 작동하는지 지속적으로 평가하는 것이라고 덧붙였다.

## 개인 자동매매에 적용하면
MT5 터미널을 여러 개 돌리는 경우에도 같은 구분이 유용하다. 시세 분석과 EA 작성은 AI에 맡기더라도, 실제 주문을 내는 권한은 분리하고 손실 한도와 감사 기록은 AI 바깥의 고정된 규칙으로 유지하는 방식이다.
