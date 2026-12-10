---
title: "GitHub 트렌드: icm-architect — ‘폴더 구조가 곧 에이전트 설계도’. 번호 붙은 폴더가 순서를, 계층이 맥락 범위를, 마크다운이 상태를 맡는다. 기존 폴더·볼트를 ICM 작업공간으로 재구성까지, 주간 +8,500 스타"
date: 2026-12-11T07:40:00+09:00
category: "GitHub 트렌드"
slug: "github-icm-architect"
summary: "RinDig/icm-architect가 이번 주 +8,500 스타(누적 약 1.1만, MIT)로 AI 에이전트 주간 트렌딩 3위에 올랐다. 오케스트레이션 코드 대신 폴더 구조로 에이전트 작업을 설계하는 ICM(Interpretable Context Methodology)을 만들어 주는 에이전트 스킬이다. ‘Build’ 모드는 내가 설명한 업무에서 단계·검사·고정/회차별 요소를 뽑아 최소 작업공간을 만들고, ‘Restructure’ 모드는 기존 폴더·저장소·볼트의 파일을 분류하고 이동 계획을 승인받은 뒤 옮기고 검증한다. 모든 단계는 사람·스크립트·소형 모델의 ‘검사’로 끝나고, 기억 없는 에이전트가 파일만 보고 상태를 파악하는지 ‘워크 테스트’로 확인한다. Claude Code·Codex·Gemini CLI·Cursor 등 Agent Skills 지원 도구에서 쓴다."
---

## 한줄 요약
멀티 에이전트 프레임워크를 짜는 대신 **폴더를 잘 짜면** 에이전트 하나로 충분하다는 주장이, 설치 가능한 스킬로 나와 이번 주 크게 떴다([GitHub — RinDig/icm-architect](https://github.com/RinDig/icm-architect)).

## ICM이 뭔가
- **번호 붙은 폴더 = 순서**, **폴더 계층 = 맥락 범위**, **평범한 마크다운 = 상태.** 에이전트는 “지금 이 단계에서 읽을 파일”만 읽고, 사람은 아무 폴더나 열어 시스템이 어디까지 왔는지 본다. 근거 논문은 Van Clief·McDermott의 ‘Interpretable Context Methodology: Folder Structure as Agent Architecture’([arXiv 2603.16021](https://arxiv.org/abs/2603.16021)).
- **세 가지 부품:** 시퀀스(번호 단계, 앞 단계 출력이 다음 입력), 선반(같은 모양 파일 폴더), 카탈로그(아래를 가리키는 작은 목차 파일).
- **다섯 가지 형태:** 파이프라인, 레코드 라이브러리, **지식 번들**(녹취·리서치로 만들되 모든 인용을 원문과 대조), 컨텍스트 맵, 시스템 맵. 서로 중첩된다.

## 두 가지 모드
- **Build:** “X용 작업공간 만들어줘” → 내 설명에서 단계·검사 지점·고정 요소/회차별 요소를 뽑아 **가장 작은** 작업공간을 만든다.
- **Restructure:** 기존 폴더·저장소·**볼트**를 감사해 파일마다 catalog/contract/factory/product/dead로 분류하고, 무엇이 그 파일을 참조하는지 찾고, **이동 계획을 승인받은 뒤** 옮기고 검증한다.
- 모든 단계 끝엔 **검사**(사람·스크립트·소형 모델). 완성본은 **워크 테스트** — 기억이 없는 에이전트가 파일만 보고 방향을 잡고, 일하고, 상태를 보고할 수 있어야 통과.
- 진입 파일은 `AGENTS.md`. 링크 검사·인덱스 생성·인용 대조·작업공간 그래프 그리기용 표준 라이브러리 파이썬 스크립트 포함(선택).

## 써보기
- Claude Code는 `~/.claude/skills/`, Codex·Gemini CLI는 `~/.agents/skills/`에 `icm-architect` 폴더째 넣고 “ICM this” 또는 “structure this for agents”.
- 저장소 최근 커밋은 10월 말 — 이번 주 급등은 새 버전보다 **입소문**에 가깝다.

## 왜 중요한가 — 세컨드 브레인 관점
- Obsidian 볼트를 ‘실행보드 + 지식 저장소’로 쓰는 사람에게 Restructure 모드는 흥미롭다. 폴더·노트를 **에이전트가 읽기 좋은 구조**로 재배치하되, 이동 계획을 먼저 승인받는 방식이라 “AI가 볼트를 헤집는” 사고를 피한다. 실제 볼트에 쓰기 전엔 복사본에서 먼저 돌려볼 것.
- LLM Wiki가 ‘무엇을 쓸까’라면 ICM은 ‘어디에 둘까’다. 인용을 원문과 대조하는 지식 번들, 기억 없는 에이전트로 하는 워크 테스트는 위키 품질 점검 규칙으로 그대로 가져다 쓸 만하다.

## 출처
- [GitHub — RinDig/icm-architect (README)](https://github.com/RinDig/icm-architect)
- [arXiv 2603.16021 — Interpretable Context Methodology](https://arxiv.org/abs/2603.16021)
- [AgentRank — Trending AI repos this week (12/10)](https://agentrank.store/trending/week/)
