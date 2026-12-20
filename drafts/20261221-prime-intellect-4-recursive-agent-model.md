---
title: "Prime Intellect, 장기 에이전트 작업용 오픈 모델 ‘INTELLECT-4’ MIT 공개 — 284B MoE·활성 13B, 파이썬 커널로 도구 호출·컨텍스트 자체 압축·서브에이전트 위임하는 ‘재귀 언어 모델’, OpenRouter 입력 $0.10·출력 $0.40"
date: 2026-12-21T07:01:00+09:00
category: "AI 모델 업데이트"
slug: "prime-intellect-4-recursive-agent-model"
summary: "Prime Intellect가 12월 18일 장기 에이전트 작업을 겨냥한 오픈 웨이트 모델 INTELLECT-4를 공개했다. DeepSeek-V4-Flash 베이스에서 직접 사후학습한 284B MoE(활성 13B)로, 100만 토큰 컨텍스트를 지원하고 MIT 라이선스다. 모델은 지속되는 파이썬 커널에 코드를 써서 행동하고, 코드로 도구를 부르며, 컨텍스트 창을 넘어 계속 일하도록 스스로 컨텍스트를 압축하고, 하위 작업을 서브에이전트에 맡기는 ‘재귀 언어 모델(RLM)’로 훈련됐다."
---

## 한줄 요약
**INTELLECT-4**는 몇 시간에서 며칠씩 이어지는 **장기 에이전트 작업**을 위해 설계된 오픈 웨이트 모델로, 가중치와 함께 이를 만든 학습 스택(prime-rl, verifiers, Prime Agent)까지 공개됐다([Prime Intellect 블로그, 12/18](https://www.primeintellect.ai/blog/intellect-4); [Hugging Face 모델 카드](https://huggingface.co/PrimeIntellect/INTELLECT-4)).

## 핵심 사양
- **구조:** 284B 파라미터 MoE, 토큰당 활성 **13B**. 텍스트 전용, **100만 토큰** 컨텍스트, 추론 강도 low·high·max.
- **베이스:** DeepSeek-V4-Flash-Base. 데이터 생성, SFT, 비동기 강화학습, 평가를 모두 자체 플랫폼 ‘Model Factory’에서 수행했다.
- **라이선스:** MIT. 가중치는 BF16·MXFP8로 제공된다.

## ‘재귀 언어 모델’이란
- 모델은 **지속되는 파이썬 커널에 코드를 써서** 행동한다.
- **코드로 도구를 호출**하고, 컨텍스트 창 끝을 넘어서도 작업을 이어 가도록 **스스로 컨텍스트를 압축**한다.
- 하위 작업을 **서브에이전트에 위임**한다. 자사 하네스 **Prime Agent**와 함께 설계·학습됐기 때문에, 제작사도 Prime Agent에서 먼저 써 보길 권한다.

## 성능과 비용
- 제작사 평가에서 전체 평균은 **54.3%**로, 비교한 오픈 웨이트 모델 가운데 가장 높았다(Inkling 2 Small 54.0%, GLM-5.3 Flash 49.3%, 같은 베이스의 DeepSeek-V4-Flash-0731 48.0%).
- 장기 작업 지표인 SWE-sweep 2.35, 지식노동 지표 APEX-Agents 1.1 64.3으로 비교군 1위였지만, DeepSWE 1.1(58.0)은 Inkling 2 Small(72.1)·GLM-5.3 Flash(63.7)에 못 미쳤다. 비교 모델은 Claude Code·Pi·DeepSeek Harness 등 서로 다른 하네스에서 돌렸다는 점도 감안해야 한다.
- 강화학습은 B200 GPU 456개로 9.5일간 진행됐고, 최대 강도의 DeepSWE 점수는 38.0%에서 56.6%로 올랐다.
- OpenRouter 기준 가격은 **입력 100만 토큰당 0.10달러, 출력 0.40달러**, 출시일은 12월 19일로 표기돼 있다([OpenRouter](https://openrouter.ai/prime-intellect/intellect-4)).

## 실전 시사점
INTELLECT-4의 의미는 점수보다 **모델과 하네스를 한 쌍으로 설계**했다는 데 있다. 컨텍스트 압축과 서브에이전트 위임을 모델이 직접 하도록 학습했기 때문에, 긴 작업을 돌리는 개발자라면 모델만 바꿔 끼우기보다 **Prime Agent 하네스와 함께** 시험해 보는 편이 설계 의도에 맞다. 자체 에이전트를 학습시키려는 팀에는 공개된 학습 스택 자체가 참고 자료가 된다.
