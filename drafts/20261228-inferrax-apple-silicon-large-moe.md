---
title: "AI 모델: ‘Inferrax’ — Apple Silicon에서 95B MoE 모델을 약 23GiB 메모리로 돌리는 로컬 추론 엔진"
date: 2026-12-28T07:05:10+09:00
category: "AI 모델"
slug: "inferrax-apple-silicon-large-moe"
summary: "MIT 라이선스의 Rust·Metal 추론 엔진 Inferrax는 자주 쓰는 전문가 가중치만 메모리에 두고 나머지는 저장장치에서 읽어 큰 MoE 모델을 Mac에서 실행한다. 개발자 측정 기준으로 95B 모델의 최대 메모리는 약 23GiB였으며, 12월 27일 AI 뉴스 브리핑에서 소개됐다."
---

## 한줄 요약
Apple Silicon 전용 추론 엔진 **Inferrax**가 큰 혼합 전문가(MoE) 모델을 비교적 작은 메모리의 Mac에서 실행하는 방법을 제시했다. 12월 23일(KST) GitHub에 공개됐고, 12월 27일 AI Breaking Wire의 일일 브리핑에 소개됐다([GitHub](https://github.com/erfanzar/inferrax), [AI Breaking Wire](https://aibreakingwire.com/news/ai-brief-2026-12-27)).

## 필요한 전문가만 메모리에
MoE 모델은 토큰마다 전체 가중치 중 일부 전문가만 사용한다. Inferrax는 자주 쓰이는 전문가를 크기가 고정된 GPU 메모리 영역에 유지하고, 없는 전문가는 다른 계산과 동시에 저장장치에서 읽어온다.
- 개발자 설명에 따르면 디스크에서 46.55GiB인 95B-A7B 모델은 Apple MLX로 전체를 올리면 42.6GiB가 필요하다. 이 모델은 층마다 512개 전문가 중 10개만 활성화한다.
- 4비트 양자화와 특정 캐시 설정에서 Inferrax의 최대 메모리는 **23.19GiB**였다.
- Python, MLX 런타임, llama.cpp에 의존하지 않으며 OpenAI·Anthropic 호환 서버와 이미지 입력을 지원한다. Claude Code, Codex, OpenCode 등을 로컬 모델에 연결해 실행하는 기능도 있다.

## 해석할 때 주의할 점
메모리를 더 줄이면 속도가 떨어진다. 개발자가 적은 두 가지 더 작은 설정에서는 각각 초당 52.8토큰과 25.5토큰이 기록됐다. 또한 저장소의 일부 수치를 보면 설정한 상한보다 실제 최대 메모리가 높게 나타나므로, 여유 메모리를 두고 시험해야 한다.

모든 수치는 개발자 자체 측정이며 Apple Silicon macOS에서만 동작한다. 그래도 로컬 에이전트나 개인 노트 검색에 **외부 API 없이 더 큰 모델을 쓰려는 사용자**에게는 살펴볼 만한 접근이다.
