---
title: "AI 비즈니스: White Circle — AI 에이전트 옆에 붙는 ‘독립 감독관’. 프롬프트가 아니라 에이전트의 행동 전체를 실시간으로 막는다. 시드 7개월 만에 시리즈 A 6,000만 달러, 기업가치 5억 달러"
date: 2026-12-15T07:00:00+09:00
category: "AI 비즈니스"
slug: "white-circle-ai-business"
summary: "파리의 White Circle이 12/8 DST Global Partners 주도로 시리즈 A 6,000만 달러를 유치했다(발표상 기업가치 5억 달러, BOND·QuantumLight 신규 참여). 5월 시드 1,100만 달러 이후 7개월 만이다. 파는 것은 모델 회사와 분리된 ‘감독 레이어’ — 고객이 평문으로 정책을 쓰면, 자체 분류 모델이 사용자 입력·모델 답변·파일·이미지·에이전트 실행 그래프 전체를 실시간으로 검사해 위험한 출력, 프롬프트 인젝션, 허락 안 된 행동을 막는다. 공개 고객은 Lovable(“하루 수백만 건 상호작용 보호”). 요금은 Startup/Enterprise 두 플랜, 가격은 비공개(영업 협의). 매출·고객 수도 공개되지 않았다."
---

## 한줄 요약
에이전트가 ‘말’에서 ‘행동’으로 넘어가자, **“모델을 만든 회사가 아닌 제3자가 실시간으로 지켜보는 것”** 자체가 상품이 됐다([BusinessWire, 12/8](https://www.businesswire.com/news/home/20261208520276/en/White-Circle-Raises-%2460-Million-to-Build-Real-Time-Supervision-for-AI-Agents)).

## 무엇을 파나
- **독립 통제 레이어:** 어떤 모델·제공사를 쓰든 상관없이 붙는다. 고객은 세션의 새 이벤트를 **API 엔드포인트 하나**로 보내고, White Circle이 정책을 평가·집행한다.
- **정책은 평문으로:** “피싱 사이트 생성 금지” 같은 규칙을 말로 쓰면 자체 분류 모델이 집행. 기능·용도·이벤트 종류·사용자 그룹별로 범위 지정, **과거 트래픽에 백테스트**한 뒤 배포.
- **검사 대상:** 사용자 프롬프트, 모델 답변, 파일·이미지, **에이전트 실행 전 과정**. 막기·고쳐 쓰기·사람에게 넘기기 중 선택.
- **운영 도구:** 실시간 대시보드, 이상 패턴 알림, 감사 로그, 사람 검토 큐, 사용자별 위험 점수(반복 악용자 추적).

## 고객 사례: Lovable
- 바이브 코딩 서비스 Lovable에선 사용자가 피싱 사이트·악성코드·도박 사이트를 만들게 하거나, 위험한 시스템 명령을 실행시키려는 시도가 끊이지 않는다. 모델 자체의 이탈도 위험 요인.
- White Circle은 이 파이프라인에 감독 레이어로 들어가 있고, Lovable CISO는 “하루 수백만 건의 AI 상호작용을 보호한다”고 말했다(회사 사례 페이지).
- 회사는 고객 분야로 핀테크·교육·소프트웨어를 든다.

## 어떻게 돈을 버나
| 플랜 | 포함 |
|---|---|
| Startup | 정책 기반 가드레일, 커스텀 정책, 실시간 분석 |
| Enterprise | + 자동 레드팀, 자동 패치, 정책 제안, **사용량 무제한**, 우선 처리, 온프레미스/VPC, SSO, 규정 준수 보고, 전담 매니저 |
- 가격표는 없다(영업 협의). ‘무제한 사용’이 상위 플랜 특전인 걸 보면 **검사 트래픽량에 따라 과금되는 구조**로 읽힌다.
- 비교용 공개 가격: AWS Bedrock Guardrails는 텍스트 1,000단위당 0.15달러([Enki 정리](https://enkitools.com/news/white-circle-gets-60m-from-dst-global-to-police-ai-agents-28f15a)). White Circle은 ‘에이전트 실행 그래프 전체’를 본다는 점으로 프리미엄을 받으려 한다.

## 숫자
| 항목 | 내용 |
|---|---|
| 시리즈 A | 6,000만 달러, DST Global Partners 주도(12/8) |
| 기업가치 | 5억 달러(발표상 ‘헤드라인’ 가치, 공시 확인 안 됨) |
| 시드 | 1,100만 달러(2026년 5월, Hummingbird 주도) |
| 기존 투자자 | Abstract, Saga VC, SV Angel, BoxGroup 등 |
| 회사 형태 | 공익법인(PBC), CEO 데니스 실로프 |
| 자금 용도 | 전용 GPU 확보, 에이전트 행동을 **밀리초 단위**로 검증하는 더 빠른 모델 학습(목표 100ms 미만) |
| 공개 안 된 것 | 가격, 매출, 고객 수 |

## 왜 중요한가
- 회사 추정으로 에이전트를 감독하려면 사용자 행동 하나당 2023–24년 챗봇보다 **100–400배 많은 API 호출**이 필요하다. 그만큼 ‘감시’ 자체가 큰 컴퓨트 시장이 된다.
- 최근 다룬 Runlayer(에이전트 출입 기록)·Zo Computer(사람·에이전트 권한 체계)가 **“누가 무엇을 만질 수 있나”**라면, White Circle은 **“지금 하는 행동이 괜찮은가”**를 판다. 에이전트 인프라 매출이 ‘만들기’에서 ‘통제하기’로 이동하는 흐름이 뚜렷하다.

## 주의할 점
- 자사 벤치마크(CircleGuardBench)에서 경쟁사를 앞섰다는 주장은 외부 검증이 없다. 100ms 미만은 목표치다.
- CEO는 프런티어 연구소들의 안전 검증을 ‘안전 연극’이라 비판해 왔다 — 독립 감독 시장을 키우려는 입장이기도 하다.
- 경쟁도 빠르다: Geordie AI(시리즈 A 3,000만 달러), Mindgard(3,000만 달러), 그리고 무료 오픈 웨이트 안전 분류기들.

## 출처
- [BusinessWire — White Circle Raises $60 Million (12/8)](https://www.businesswire.com/news/home/20261208520276/en/White-Circle-Raises-%2460-Million-to-Build-Real-Time-Supervision-for-AI-Agents)
- [White Circle — Lovable 사례](https://whitecircle.com/case-study/lovable)
- [White Circle — Pricing](https://whitecircle.com/pricing)
- [Enki — White Circle gets $60M from DST Global (12/8)](https://enkitools.com/news/white-circle-gets-60m-from-dst-global-to-police-ai-agents-28f15a)
