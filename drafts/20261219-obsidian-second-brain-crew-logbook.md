---
title: "Obsidian 볼트를 AI 에이전트 8종의 공용 기억으로 — ‘obsidian-second-brain’(5,727 스타)의 ‘Crew’ 공유 로그북과 야간 자동 정리"
date: 2026-12-19T07:09:00+09:00
category: "세컨드 브레인"
slug: "obsidian-second-brain-crew-logbook"
summary: "오픈소스 Obsidian 에이전트 기억 시스템 eugeniughelbur/obsidian-second-brain(5,727 스타, MIT)이 Claude Code·Codex·Gemini CLI·OpenCode·Cursor·Grok Bot 등 8개 에이전트가 하나의 플레인 마크다운 볼트를 공유하고 서로의 작업 이력을 남기는 ‘Crew’ 공유 로그북을 선보였다. /obsidian-save, /obsidian-ingest, 과거 결정과 모순을 짚는 /obsidian-challenge, 야간 모순 정리 에이전트까지 핵심 명령을 API 키 없이 실행한다. 한편 GD4AI/obsidian-llm-wiki도 12/17 v1.34.1 패치로 24개 버그를 수정했다."
---

## 한줄 요약
“Claude에서 논의한 내용을 Cursor나 Codex는 모른다”는 멀티 에이전트 시대의 기억 단절을 **내 컴퓨터의 플레인 마크다운 Obsidian 볼트 하나**로 묶어 주는 프로젝트가 빠르게 커지고 있다([eugeniughelbur/obsidian-second-brain](https://github.com/eugeniughelbur/obsidian-second-brain)). *(지난번 `obsidian` 태그로 저장하신 Obsidian+에이전트·공유 AI 메모리 흐름과 직접 연결되는 소식이다.)*

## 무엇이 다른가
- **Crew — 에이전트 공용 로그북:** Claude Code, Codex, Gemini CLI, OpenCode, Antigravity, Hermes, Pi, Grok Bot 등 **8개 에이전트**가 같은 Obsidian 볼트를 읽고 쓴다. 새 기능 **Crew**는 Claude Code·Codex·Cursor·Grok Bot이 서로 무슨 작업을 끝냈는지 한 로그북에 남겨, 도구를 바꿔 열어도 맥락이 끊기지 않게 한다.
- **노트를 쌓지 않고 갱신하는 53개 명령:**
  - `/obsidian-save`: 대화가 끝나면 인물·프로젝트·결정·할 일로 쪼개 링크된 노트로 저장.
  - `/obsidian-ingest`: 링크·PDF·워드·음성 메모·스크린샷을 넣으면 새 파일만 무작정 늘리지 않고 **기존 관련 노트를 갱신**.
  - `/obsidian-challenge`: 새 계획을 세울 때 **과거에 내가 내렸던 결정과 충돌하는 부분**을 찾아 반론을 제기.
  - **야간 예약 에이전트:** 밤사이 볼트 안의 모순을 정리하고, 고립된 노트(lonely notes)를 연결해 아침 브리프를 만들어 둔다.
- **소유권과 비용:** 모든 기억은 내 컴퓨터의 일반 마크다운 파일로 남으며, 핵심 명령은 별도 API 키 없이 기존 에이전트 세션 안에서 바로 돌아간다(MIT 라이선스, 12/18 기준 5,727 스타).

## 함께 챙길 소식: obsidian-llm-wiki v1.34.1
어제 소개한 **GD4AI/obsidian-llm-wiki**도 12월 17일 **v1.34.1 패치**를 내고 스트리밍·UI·상태 동기화 버그 24건을 수정했다([v1.34.1 릴리스](https://github.com/GD4AI/obsidian-llm-wiki/releases/tag/1.34.1)). LLM Wiki 패턴이 이제 “개념 실험”을 지나 **다중 에이전트 공유 기억 + 자동 모순 검증** 단계로 성숙하고 있다.
