---
title: "세컨드 브레인: Notion·OpenAI·마이크로소프트·엔비디아 “내 맥락은 내가 들고 다닌다” 공동 서한 — 지식베이스·스킬·지침·문서는 에이전트 간 이동, 그러나 ‘대화 기록·메모리’는 빠졌다. Anthropic도 없다"
date: 2026-12-09T07:20:00+09:00
category: "세컨드 브레인"
slug: "interoperable-context-letter"
summary: "Notion CEO 아이번 자오가 주도하고 OpenAI·마이크로소프트·엔비디아가 서명한 ‘Interoperable Context(상호운용 가능한 맥락)’ 서한이 12/7(미국 시간) 공개됐다. 여러 에이전트가 공유하는 지식베이스, 한 곳에서 재사용하는 플러그인·스킬·지침, 한 에이전트가 만든 문서를 다른 에이전트가 쓰는 것을 예로 들며 MCP·AGENTS.md·Agent Skills·Agent Plugins를 채택·확장하겠다고 약속했다. 대화 기록·메모리·개인화는 플랫폼 내부에 남아도 된다고 명시. 사양·일정·관리 기구는 아직 없고, MCP·Agent Skills를 만든 Anthropic은 명단에 없다."
---

## 한줄 요약
“에이전트를 바꿔도 내가 쌓은 맥락은 잃지 않게 하자”는 **선언**이 나왔다. 다만 아직은 약속이지 표준이 아니고, 가장 탐나는 **‘AI가 나에 대해 배운 것(메모리)’은 빠졌다**([interoperable-context.org, 12/7](https://interoperable-context.org)).

## 서한이 말하는 것
- **‘맥락’의 정의:** 습관과 선호, 신뢰하는 출처, 일하는 방식, 좋은 이메일이 어떤 모습인지 — 에이전트를 쓸모 있게 만드는 정보.
- **이동 가능해야 할 것(예시):** ① 여러 에이전트가 함께 쓰는 지식베이스, ② 한 원본에서 어떤 에이전트로든 재사용하는 플러그인·스킬·지침, ③ 한 에이전트가 만든 문서·산출물을 다른 에이전트가 이어 쓰기.
- **기반 표준:** MCP, AGENTS.md, Agent Skills, Agent Plugins를 명시. “있는 표준은 채택·확장하고, 없으면 함께 만든다.” 다른 회사는 이메일로 워킹그룹 참여 가능.
- **예외:** “대화 기록, 메모리, 개인화, 기타 내부 상태”는 에이전트나 플랫폼 안에 비공개로 남는 게 합리적일 수 있다고 적었다. 모델·시스템 기밀도 보호 대상.

## 빠진 것들
- **사양·일정·관리 기구 없음.** 서한이자 의향 표명이다([The Independent AI, 12/8](https://theindependentai.com/news/2026-12-08)).
- **메모리 제외:** 아이번 자오는 블룸버그에 “스킬, 메모리, 플러그인”을 관심사로 꼽았지만, 서한은 그보다 좁다 — 에이전트를 바꾸면 문서와 스킬은 가져가도 **비서가 나에 대해 학습한 것은 못 가져갈 수 있다**([TNW, 12/7](https://thenextweb.com/news/interoperable-context-letter-ai-agent-memories-private)).
- **Anthropic 부재:** 서한이 기반으로 꼽은 MCP와 Agent Skills를 만든 회사가 명단에 없다.

> 지난번 저장하신 Obsidian+에이전트·공유 AI 메모리(Cobrain vs AI Twin, enquire-mcp 신선도)와 이어지는 소식 — 그때 고민이 “여러 AI가 같은 기억을 쓰려면?”이었다면, 이번엔 빅테크가 **‘기억 말고 문서·스킬부터’**라고 선을 그었다.

## 왜 중요한가 (세컨드 브레인 관점)
- 결론은 단순하다: **지침·스킬·지식을 평문 파일로 내 손에 두는 사람이 이긴다.** 특정 앱의 ‘메모리’에 쌓인 것은 이번 약속에서도 이동이 보장되지 않는다. Obsidian 볼트처럼 Markdown으로 쌓아두는 방식이 정확히 서한이 말하는 ‘이동 가능한 맥락’이다.
- 실전 팁: AI가 대화 중에 알게 된 선호·결정을 **주기적으로 볼트의 결정 노트·스킬 파일로 옮겨 적는 루틴**을 두면, 도구가 바뀌어도 맥락이 살아남는다. AGENTS.md·SKILL.md 형식을 따르면 더 많은 에이전트가 그대로 읽는다.
- 업계 구도로 보면, Notion은 ‘여러 에이전트가 읽는 지식베이스’ 자리를 노리고, OpenAI·MS는 자사 에이전트로 사용자가 쉽게 넘어오는 길을 연다. 표준을 만든 Anthropic이 빠진 채 진행되면 **같은 표준의 두 갈래 확장**이 나올 위험도 있다.

## 출처
- [Interoperable Context 서한 (12/7)](https://interoperable-context.org)
- [The Next Web (12/7)](https://thenextweb.com/news/interoperable-context-letter-ai-agent-memories-private)
- [SiliconANGLE (12/7)](https://siliconangle.com/2026/12/07/nvidia-microsoft-openai-and-notion-form-ai-data-interoperability-consortium/)
- [The Independent AI (12/8)](https://theindependentai.com/news/2026-12-08)
