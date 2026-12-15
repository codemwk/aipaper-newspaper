---
title: "AI 도구: 사카나 AI ‘Sakana Code’ — 루프·도구·미들웨어를 전부 플러그인으로 갈아끼우는 오픈소스 코딩 에이전트(Apache 2.0). 기본 두뇌 Fugu Max v2는 여러 모델에 일을 나눠주는 ‘지휘자 모델’, 가격은 절반"
date: 2026-12-16T07:00:00+09:00
category: "AI 도구"
slug: "sakana-code-fugu-max-v2"
summary: "도쿄의 사카나 AI가 12/15 코딩 에이전트 Sakana Code(얼리 액세스, macOS 앱 + macOS·리눅스 CLI)와 오케스트레이션 모델 Fugu Max v2를 냈다. 하네스는 Rust 코어·CLI·플러그인 SDK를 Apache 2.0으로 공개해 제어 루프·도구·미들웨어·UI를 교체하고 시스템 프롬프트를 열람·수정할 수 있다. Fugu Max v2는 하나의 OpenAI 호환 API 뒤에서 여러 모델에 작업을 배분하고, 제공사 장애 시 응답 도중에도 우회한다. 가격은 입력 100만 토큰당 1달러·출력 4.5달러·캐시 0.1달러(v1의 2·6·0.25달러에서 인하). 회사 발표 DeepSWE 85.0%(과제당 0.56달러), Terminal-Bench 4.0 72.2%. 단, 로컬에서 돌아도 읽은 파일 내용은 클라우드로 가고, 기본값으로 학습에 쓰일 수 있다(옵트아웃 가능). EU·EEA는 미제공."
---

## 한줄 요약
‘에이전트 하네스는 열어 두고, 두뇌는 여러 모델을 지휘하는 유료 모델로’ — 사카나가 **오픈 하네스 + 독점 지휘자** 조합으로 코딩 에이전트 시장에 들어왔다([Unite.AI, 12/15](https://www.unite.ai/sakana-ai-releases-open-source-coding-agent-and-fugu-max-v2/)).

## Sakana Code: 무엇이 열려 있나
- **Rust 코어**가 에이전트 루프·도구·미들웨어·샌드박스 정책·설정을 맡고, 그 위에 `sakana` CLI와 플러그인 SDK([GitHub](https://github.com/SakanaAI/sakanacode)).
- **교체 가능:** 제어 루프, 도구, 미들웨어, 인터페이스를 플러그인으로 바꾼다. 시스템 프롬프트를 직접 보고 고칠 수 있고, 커스텀 미들웨어는 WebAssembly로.
- **권한 3단계:** Read Only / **Workspace Write(기본값 — 열린 프로젝트만 수정, 셸은 샌드박스)** / Full Access(머신 전체·네트워크).
- 앱·CLI는 무료, 모델 사용료는 Sakana API에서 종량 과금. 윈도 미지원. 코어·CLI는 ‘실험적’ 표기, 지원 응답 시간 보장 없음.

## Fugu Max v2: ‘지휘자 모델’
- 하나의 API 뒤에서 **오픈·클로즈드·커스텀 모델 풀에 일을 쪼개 배분**. 어떤 모델이 들어 있는지와 라우팅 방식은 비공개.
- v2 변경: 처음엔 성능을 최대화하고 점점 ‘비용 효율적 지휘’에 보상하는 다단계 학습, 실사용 에이전트 데이터 확대, **장애 시 응답 도중 재라우팅**(특정 제공사 의존 감소).

| 가격(100만 토큰) | v1 | v2 |
|---|---|---|
| 입력 | 2달러 | **1달러** |
| 출력 | 6달러 | **4.5달러** |
| 캐시 입력 | 0.25달러 | **0.1달러** |
- 컨텍스트 길이와 무관하게 같은 가격. EU·EEA 사용자에겐 미제공.

## 성능(회사 발표, 조건 주의)
- DeepSWE **85.0%**(high, 과제당 0.56달러) — 비교 대상 Gemini 4 Carbon 79.6%(6.15달러)는 OpenRouter 수치라 같은 조건의 정면 비교는 아니다.
- Terminal-Bench 4.0 **72.2%**(xhigh, 과제당 1.53달러).
- 같은 모델로 하네스만 바꿔 본 시험: Sakana Code 평균 해결률 75.4%(과제당 0.57달러) vs Codex 72.5%(0.59달러).

## 꼭 알아둘 데이터 정책
- 에이전트는 로컬에서 돌지만 **메시지·대화·읽은 파일 내용·첨부·도구 결과가 Sakana API로** 가고, 일부는 다른 모델 제공사가 처리할 수 있다.
- 입출력은 **기본값으로 학습에 쓰일 수 있고 사람이 검토할 수 있다**(계정 설정에서 옵트아웃). 사카나는 개인·건강·금융 정보를 넣지 말라고 안내 — 아직 특정 파일을 전송에서 제외하는 기능이 없다.

## 왜 중요한가
- 12/15호 LangChain Robin(요청 성격에 따라 모델 나누기)처럼 **‘어느 모델에 맡길지’ 자체를 상품화**하는 흐름의 연장이다. 사카나는 그 판단을 모델 안에 넣었다.
- 트레이딩 전략·API 키가 있는 저장소에선 쓰지 않는 게 맞다. 실험은 공개 가능한 사이드 프로젝트부터.

출처: [Unite.AI(12/15)](https://www.unite.ai/sakana-ai-releases-open-source-coding-agent-and-fugu-max-v2/) · [GitHub — SakanaAI/SakanaCode](https://github.com/SakanaAI/sakanacode) · [The Defiant Frontier](https://thedefiant.io/frontier/ai/sakana-ai-open-sources-sakana-code-s-core-and-cli)
