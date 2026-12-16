---
title: "AI 모델: 구글 ‘Gemini Titanium’ — 일반 Gemini에선 빼 둔 ‘해킹급’ 능력을 따로 모은 첫 사이버 보안 전용 모델. 크롬 코드에서 미지의 취약점 140개, 외부 연구자 5팀이 48시간에 제로데이 100개+. 아무나 못 쓴다"
date: 2026-12-17T07:00:00+09:00
category: "AI 모델"
slug: "gemini-titanium-cyber-model"
summary: "구글 딥마인드가 12/16(현지) 사이버 보안 전용 프런티어 모델 Gemini Titanium을 공개했다. 취약점 발견·익스플로잇·모의해킹·패치·악성코드 역분석·보안관제 지원·AI 레드팀 7개 영역용. 크롬 팀이 CodeMender로 시험해 같은 급 경쟁 모델보다 검증된 취약점을 5배 더 찾았고(미지의 취약점 140개), 패치 품질은 97%+ 사례에서 우위였다고 구글은 주장한다. Wiz는 370시간 넘게 에이전트가 못 찾던 우회 경로를 15분 만에 찾았다고. 일반 공개는 없고, 심사가 더 엄격한 새 등급 ‘Fairwind Beacon’ 파트너(핵심 인프라·동맹국 정부·인가된 레드팀)만 API로 쓴다. 가격은 입력 100만 토큰당 6달러, 출력 30달러. 같은 날 보험사 Allstate가 ‘AI 기반 공격’을 SEC에 공시했다."
---

## 한줄 요약
구글이 **공격에도 쓸 수 있는 능력은 일반 Gemini에서 빼고, 별도 모델에 모아 심사받은 방어자에게만 준다**는 방식을 택했다([구글 블로그, 12/16](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-titanium-frontier-cyber-defense/)).

## 무엇을 하나
- TechCrunch에 따르면 7개 영역용: **취약점 발견, 익스플로잇(악용 가능성 확인), 모의해킹, 버그 패치, 악성코드 역분석, 보안관제(SOC) 지원, AI 레드팀**([TechCrunch](https://techcrunch.com/2026/12/16/google-launches-titanium-its-first-dedicated-frontier-cyber-model/)).
- 구글이 내세운 사례(모두 회사 측 수치):
- 크롬: 자동 취약점 탐지·패치 에이전트 **CodeMender**로 Chromium 코드에 시험 → 같은 급 경쟁 모델보다 **검증된 취약점 5배**, 그중 **알려지지 않았던 취약점 140개**. 패치 품질은 **97% 이상** 사례에서 다른 모델보다 낫다고.
- Wiz: AI 모의해킹 도구 **Red Agent**에서, 에이전트가 **370시간 넘게** 돌려도 치명적 발견이 0이던 대상에서 JS 파일 속 숨은 경로 → 내부 프록시 허용목록 우회 → 인증 없는 클라우드 접근까지 **15분**.
- 외부 연구자 5팀이 **48시간** 동안 쓰고 제로데이 **100개 이상** 발견(공개 중이거나 공개 예정).
- 벤치마크(WebExploitBench, SRE Bench, SEC-bench Pro 등)에서 OpenAI GPT Astra, Anthropic Claude Fable 같은 경쟁 사이버 모델을 앞선다고 주장.

## 누가, 얼마에
| 항목 | 내용 |
|---|---|
| 접근 | 새 등급 **Fairwind Beacon** — 핵심 인프라 운영사, 동맹국 정부, 인가된 레드팀·보안연구 업체 등 추가 심사 통과자 |
| 경로 | API, 몇 주 안에 CodeMender. Wiz Red Agent(비공개 프리뷰)로도 간접 제공 |
| 가격 | 입력 100만 토큰당 **6달러**, 출력 **30달러** |
| 일반 공개 | 계획 없음 — “주력 Gemini 모델로 낼 계획은 지금 없다”(CNBC 인용) |

## 왜 중요한가
- **‘능력별 배포’**가 표준이 되어 간다. OpenAI·Anthropic이 이미 사이버 특화 모델을 따로 두고 있고, 구글도 같은 길을 택했다. 일반 모델은 안전하게, 위험한 능력은 신원 확인된 곳에만.
- 같은 날 보험사 Allstate가 11월 장애 원인을 **AI 기반 사이버 공격**이라고 SEC에 공시했다(별도 기사). 공격 쪽 자동화가 현실이 되면서, 방어 쪽도 ‘사람 수백 시간’ 대신 ‘모델 몇 시간’으로 경쟁하는 국면이다.
- 개인 개발자에게 직접 열린 건 아니지만, 내가 쓰는 브라우저·오픈소스 라이브러리의 패치 속도가 빨라지는 형태로 체감될 가능성이 크다.

출처: [Google 블로그](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-titanium-frontier-cyber-defense/) · [TechCrunch](https://techcrunch.com/2026/12/16/google-launches-titanium-its-first-dedicated-frontier-cyber-model/) · [CNBC](https://www.cnbc.com/2026/12/16/google-gemini-titanium-cybersecurity-ai-wiz.html)
