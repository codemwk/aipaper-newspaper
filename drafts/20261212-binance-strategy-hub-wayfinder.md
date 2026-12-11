---
title: "AI 트레이딩: 예고했던 바이낸스 AI Pro ‘전략 허브’가 열렸다 — 그리드 등 첫 묶음 무료, 배포 전 백테스트 확인·사용자 승인 필수, 크레딧 떨어지면 ‘포지션은 두고 일시정지’. 웨이파인더는 Simple Mode + 로컬 MCP 70개 도구"
date: 2026-12-12T07:35:00+09:00
category: "AI 트레이딩"
slug: "binance-strategy-hub-wayfinder"
summary: "12/1호에서 ‘곧’이라고 전한 바이낸스 AI Pro의 Strategy Hub가 12/8 출시됐다. 거래(현물·선물, 그리드 포함)·기회 탐색·시장 인사이트 세 범주의 기성 전략을 무료로 제공하고, 카드에 과거 데이터 백테스트 성과를 보여 준다(‘참고용’ 명시). 대화로 설명·파라미터 수정 후 사용자가 워크플로를 확인해야 배포되며, 배포 후엔 원본 템플릿이 바뀌어도 자동 반영되지 않는다. 크레딧 소진 시 전략은 멈추지만 포지션·주문은 그대로 남는다. 실거래는 수동 입금하는 전용 AI 전략 계좌에서, 외부 출금은 불가. 크립토 AI 트레이딩 앱 Wayfinder는 12/10 ‘Simple Mode’를 기본 화면으로 바꾸고, Claude Code·Codex 등에서 쓰는 MIT 라이선스 Paths SDK(로컬 MCP 도구 약 70개)를 공개했다."
---

## 한줄 요약
거래소 AI 기능이 **“말로 전략 짜기” → “검증된 틀 + 백테스트 + 승인”**으로 정리되고 있다. 바이낸스는 예고대로 템플릿 허브를 열었고, 웨이파인더는 같은 능력을 **외부 에이전트에게 MCP로** 열었다.

## 바이낸스 AI Pro — Strategy Hub (12/8)
- **세 범주:** ① 거래(현물·선물, 그리드 등 — 조건 충족 시 주문·익절·손절 실행) ② 기회 탐색 ③ 시장 인사이트(②③은 주문 없이 리포트·신호 알림만)([crypto.news](https://crypto.news/binance-ai-pro-strategy-hub-free-trading-strategies/)).
- **백테스트 표시:** 일부 카드에 과거 데이터 시뮬레이션 성과. 바이낸스 스스로 *“참고용일 뿐 실거래 성과나 미래 수익을 의미하지 않는다”*고 명시.
- **흐름:** 카드 선택 → AI Pro 대화로 가져오기(설명·수정·복사) → 규칙 설명 요청·파라미터 변경 → **워크플로 확인 후에만 배포.** 데스크톱은 전략 구성 요소를 보는 시각 캔버스, 모바일은 대화로 수정.
- **안전 장치 디테일**
  - 배포된 전략은 원본과 **분리** — 바이낸스가 템플릿을 고쳐도 내 전략은 안 바뀜
  - 크레딧 소진 → 전략 **일시정지**, 그러나 **포지션 청산·미체결 주문 취소는 안 함**
  - 실거래는 **수동 입금한 전용 AI 전략 계좌**에서만, AI의 외부 지갑 출금 불가
  - 실거래·모의거래·신호 합쳐 동시 워크플로 최대 10개
- **가격:** 첫 묶음 전략은 무료(AI 크레딧·거래 수수료는 별도). Basic 무료(월 25만 크레딧), Premium 월 19.99 USDC(1,000만 크레딧).

## Wayfinder — Simple Mode (12/10)
- 크립토·Hyperliquid 무기한 선물·Polymarket 예측시장 포지션을 **한 포트폴리오 화면**에. “오늘 뭐가 움직여?”, “손절 포함 선물 셋업 찾아줘” 식으로 묻고, 에이전트가 근거와 함께 주문을 준비 → 승인 또는 설정한 규칙대로 실행([보도자료](https://www.globenewswire.com/news-release/2026/12/10/3419610/0/en/wayfinder-unveils-simple-mode-making-ai-powered-crypto-trading-as-easy-as-asking-a-question.html)).
- **외부 에이전트 연결:** API 키 하나 + MCP로 Claude Code·Codex·OpenCode·Hermes에서 사용. MIT 라이선스 **Paths SDK — 로컬 MCP 서버 도구 약 70개.**
- 비수탁형(내 지갑에서 실행), Hyperliquid 트레일링 스톱 지원.
- 주의: 자체 토큰($PROMPT) 결제 시 10% 할인·소각 구조가 붙어 있다. 토큰 경제와 묶인 서비스라는 점은 감안할 것.

## 체크 포인트
- 바이낸스의 **“크레딧이 떨어지면 멈추되 포지션은 남는다”**는 양날의 검이다. 손절 주문이 거래소에 걸려 있지 않은 전략이라면, 멈춘 사이 포지션이 무방비가 될 수 있다. 배포 전 손절이 **서버 측 주문**으로 들어가는지 확인해야 한다.
- 백테스트 카드는 참고용 — 직접 기간을 바꿔 다시 돌려 보는 습관이 필요하다.

## 왜 중요한가
- 개인 자동매매 설계의 정답지가 거래소 쪽에서 나오고 있다: **전용 서브계좌 + 출금 차단 + 배포 전 승인 + 템플릿과 실행본 분리.** 직접 만드는 봇(VYRON)에도 그대로 옮길 만한 체크리스트다.

## 출처
- [crypto.news — Binance AI Pro launches Strategy Hub (12/8)](https://crypto.news/binance-ai-pro-strategy-hub-free-trading-strategies/)
- [GlobeNewswire — Wayfinder Unveils Simple Mode (12/10)](https://www.globenewswire.com/news-release/2026/12/10/3419610/0/en/wayfinder-unveils-simple-mode-making-ai-powered-crypto-trading-as-easy-as-asking-a-question.html)
