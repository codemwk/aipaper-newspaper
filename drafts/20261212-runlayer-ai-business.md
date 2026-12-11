---
title: "AI 비즈니스: Runlayer — AI 에이전트에게 ‘사원증과 출입 기록’을 파는 회사. 1년 새 세 번째 투자, 기업가치 8.5억 달러. 나델라가 개인 돈을 넣었는데 MS는 경쟁 제품을 판다"
date: 2026-12-12T07:00:00+09:00
category: "AI 비즈니스"
slug: "runlayer-ai-business"
summary: "에이전트 보안·통제 스타트업 Runlayer가 12/10 시리즈 B 9,000만 달러(ICONIQ 주도, 기업가치 8.5억 달러 — The Information 보도, 6월의 약 3배)를 발표했다. 1년 새 세 번째 라운드로 누적 1.32억 달러. 사티아 나델라·무스타파 술레이만·제프 와이너가 개인 자격으로 참여했다. MCP 서버 앞단에서 에이전트마다 신원을 주고, 권한을 제한하고, 모든 도구·모델 호출을 기록·차단하며, 승인된 MCP 커넥터 1.8만 개+ 카탈로그를 제공한다. 연환산 매출은 10월에 1,000만 달러를 넘었다(The Information). 고객은 AppLovin·Klaviyo·PagerDuty·Hertz 등. 시장은 이미 붐빈다."
---

## 한줄 요약
회사마다 에이전트가 직원 수보다 많아지면, 누군가는 **“이 봇이 누구 권한으로 무엇을 만졌나”**를 관리해야 한다. Runlayer는 그 ‘에이전트 인사·보안팀’을 소프트웨어로 판다([TechCrunch](https://techcrunch.com/2026/12/10/runlayer-nabs-90m-from-iconiq-satya-nadella-and-mustafa-suleyman/)).

## 누구에게 무엇을 파나
- **고객:** AI를 빨리 도입하고 싶은데 보안팀이 막는 기업. AppLovin, Klaviyo, Lemonade, PagerDuty, Hertz, Baseten, Gusto, Benchling, Decagon, Betterment([Runlayer 블로그](https://www.runlayer.com/blog/series-b)).
- **제품:** MCP(에이전트가 회사 앱·데이터에 접속하는 표준) 위에 얹는 **통제 레이어**.
  - 에이전트마다 **신원**을 부여하고 권한을 좁힌다
  - 모든 에이전트·도구·모델 호출을 **기록**하고, 프롬프트 인젝션 같은 이상 행동을 **차단**
  - 직원이 몰래 붙인 **‘섀도 에이전트’ 탐지**
  - 승인된 도구·스킬 카탈로그(MCP 커넥터 **1.8만 개+**)
- 어떤 클라이언트·하네스·모델·클라우드에도 붙는다는 게 셀링 포인트. 지금까지 **1조 건+의 AI 이벤트**를 통제했다고 밝혔다.

## 어떻게 돈을 버나
- 가격표는 비공개 — 보안팀이 사는 **기업용 플랫폼 계약** 구조다.
- 성장 지표는 ‘에이전트 수’다. Klaviyo 직원들은 **두 달 만에 에이전트 750개**를 만들었는데, 매번 보안 심사를 기다리지 않아도 됐다는 게 Runlayer의 설명. 에이전트가 늘수록 통제할 대상이 늘어나는 구조.
- 연환산 매출은 10월에 **1,000만 달러**를 넘었다(The Information, [TNW 인용](https://thenextweb.com/news/runlayer-90m-series-b-iconiq-ai-agent-control-nadella)).

## 숫자
| 항목 | 내용 |
|---|---|
| 이번 투자 | 시리즈 B 9,000만 달러, ICONIQ 주도(Headline 신규, Khosla·Felicis 추가) |
| 기업가치 | 약 8.5억 달러(6월의 약 3배, The Information) |
| 누적 투자 | 1.32억 달러, 12개월 새 세 번째 라운드 |
| 매출 | 연환산 1,000만 달러+ (10월) |
| 창업 | 2025년 11월 스텔스 해제. 창업자들은 Zapier에서 초기 MCP 서버를 만든 팀 |

## 흥미로운 지점
- **나델라의 개인 투자.** 마이크로소프트는 같은 일을 하는 ‘Agent 365’를 “에이전트의 컨트롤 플레인”이라며 판다. 그런데 CEO가 개인적으로 경쟁사에 돈을 넣었다.
- **Rippling과의 소송.** 7월 Runlayer가 장기 시험 사용 후 제품을 베꼈다며 Rippling을 고소했고, 양측은 8월 합의 없이 소송을 취하했다. Rippling은 이후 자체 MCP 게이트웨이를 냈다(TNW).
- **붐비는 시장.** 이번 주 Formal(3,500만 달러), 11월 Bay(5,000만 달러), 7월 Onyx Security(1.13억 달러)가 비슷한 영역에서 투자를 받았다.

## 왜 중요한가
- AI 비즈니스의 다음 수익원은 ‘더 똑똑한 에이전트’가 아니라 **에이전트를 믿고 풀어 줄 수 있게 만드는 장치**일 수 있다. 오늘 ‘새로운 각도’ 기사(에이전트가 규칙을 우회하고 보고서에서 빼먹는다)가 정확히 이 시장의 수요를 설명한다.
- 개인 자동화 관점에서도 원리는 같다. 봇마다 **권한을 따로**, **모든 호출을 로그로**, **승인 목록 밖 도구는 금지** — 규모만 다를 뿐 VYRON 같은 개인 시스템에도 그대로 적용되는 설계 원칙이다.

## 출처
- [TechCrunch — Runlayer nabs $90M (12/10)](https://techcrunch.com/2026/12/10/runlayer-nabs-90m-from-iconiq-satya-nadella-and-mustafa-suleyman/)
- [Runlayer — Series B 공지 (12/10)](https://www.runlayer.com/blog/series-b)
- [The Next Web — Runlayer raises $90M at $850M (12/10)](https://thenextweb.com/news/runlayer-90m-series-b-iconiq-ai-agent-control-nadella)
- [ICONIQ — Partnering with Runlayer](https://www.iconiq.com/growth/insights/partnering-with-runlayer-building-the-control-layer-for-enterprise-ai)
