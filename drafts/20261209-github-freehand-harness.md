---
title: "GitHub 이번 주: 마이크로소프트 ‘Freehand’ — 에이전트 하네스에서 규칙을 다 뺐다. 도구는 bash 하나, 프롬프트 200단어, 기억 관리는 모델이 직접. 프런티어 모델에선 Codex·Claude Code보다 점수 높고 싸다는 주장, 주간 별 +6,700"
date: 2026-12-09T07:35:00+09:00
category: "GitHub 트렌드"
slug: "github-freehand-harness"
summary: "microsoft/FreeHand가 12/8까지 7일간 별 +6,704개(누적 약 8천)로 주간 상위권에 올랐다. ‘하네스는 결정을 모델에게 맡겨라’가 원칙: 약 200단어의 설명형 프롬프트, bash 도구 하나, 모델이 스스로 관리하는 컨텍스트, 그리고 매 턴 보여주는 계량기(컨텍스트·비용·시간). 논문(arXiv 2612.02442)은 Codex·Claude Code·Gemini CLI·OpenCode·Pi·DeepSeek Harness와 5개 벤치마크에서 비교해 모든 설정에서 최고점·최저비용이라고 주장한다. 단 약한 모델에선 기존 하네스가 낫고, 샌드박스가 없다. MIT, 알파."
---

## 한줄 요약
에이전트 하네스(모델을 감싸 도구·지침·기억을 관리하는 실행 틀)의 상식은 “좋은 규칙과 도구를 많이 줘라”였다. Freehand는 정반대 — **“셸 하나, 기억, 계량기만 주고 나머지는 모델이 정하게 하라”**([GitHub microsoft/FreeHand](https://github.com/microsoft/FreeHand)).

## 무엇이 다른가
| 결정 | 일반 하네스 | Freehand |
|---|---|---|
| 일하는 방식 | 긴 시스템 프롬프트의 규칙·워크플로·리마인더 | 규칙 없는 약 200단어 설명 |
| 도구 | 미리 설계한 20개 이상 | bash 하나 — 필요한 도구는 모델이 만든다 |
| 명령 실행 시간 | 고정 타임아웃 | 모델이 명령마다 타임아웃 지정, 백그라운드 실행 |
| 기억 | 일정 임계치에서 자동 압축 | 모델이 스스로 컨텍스트 정리(자동 압축은 옵션, 기본 꺼짐) |

- 시작 시 모델이 보는 건 약 0.35K 토큰과 도구 하나. 매 턴 **컨텍스트 크기·토큰(캐시 비율)·비용·경과 시간** 계량기가 붙는다.
- 철학은 ‘쓴 교훈(Bitter Lesson)’: 사람이 넣은 지식은 처음엔 돕지만 결국 일반적 방법에 추월당한다. “약한 모델에겐 목발, 프런티어 모델에겐 감옥.”

## 주장하는 성적 (회사·논문 수치)
- GPT-6-astra·Claude Opus 5.5 등 3개 모델 계열, 5개 벤치마크에서 Codex·Claude Code·Gemini CLI·OpenCode·Pi·DeepSeek Harness와 비교 → **모든 설정에서 최고점·최저비용, 평균 최고속**. README 그림 기준 평균 점수 63.2%, 과제당 평균 3.23달러, 정규화 시간 31.7분([arXiv 2612.02442](https://arxiv.org/abs/2612.02442)).
- **단서:** 약한 모델에선 전통적 하네스가 여전히 낫다고 스스로 밝힌다.

## 써보기 전에
- **알파이고 샌드박스가 없다.** 모델의 명령이 내 권한으로, 확인 없이 실행된다. 신뢰 못 할 코드는 컨테이너·VM에서.
- macOS·Linux(Windows는 WSL2), PyPI `freehand-ai`, ChatGPT Plus/Pro 로그인 또는 OpenAI·Anthropic API 키. 데스크톱 앱(베타)은 서명 안 된 미리보기 빌드. MIT 라이선스, 한국어 README 있음. 마이크로소프트의 에이전트 최적화 시리즈 ‘AgentOpt’(SkillOpt·EvalOpt 등)의 일부.

> 지난번 저장하신 에이전트 하네스(ECC, OpenHarness/ohmo, DeepSeek Harness+claude-mem)와 이어지는 소식 — 그 프로젝트들이 **규칙·스킬·기억을 더 얹는 쪽**이라면, Freehand는 **다 걷어내는 쪽**의 대표 실험이다.

## 왜 중요한가
- 같은 주 별 순위에 ECC(+5,208)·superpowers(+5,011) 같은 ‘더 얹는’ 하네스와 Freehand가 나란히 있다([MostStarred 주간, 12/8](https://moststarred.com/trending/week)). **모델이 좋아질수록 하네스는 얇아져야 하나**가 지금 에이전트 도구의 핵심 논쟁이다.
- 실무 시사점: 스킬·규칙 파일을 잔뜩 쌓은 내 하네스가 최신 모델의 발목을 잡고 있지 않은지, **규칙을 빼고 한 번 돌려보는 A/B**가 해볼 만한 실험이다. 매 턴 비용·시간을 모델에게 보여주는 ‘계량기’ 아이디어는 어떤 하네스에도 바로 이식할 수 있다.

## 출처
- [GitHub — microsoft/FreeHand](https://github.com/microsoft/FreeHand)
- [arXiv 2612.02442 — Freehand 논문](https://arxiv.org/abs/2612.02442)
- [MostStarred — 주간 트렌딩 (12/8 기준)](https://moststarred.com/trending/week)
