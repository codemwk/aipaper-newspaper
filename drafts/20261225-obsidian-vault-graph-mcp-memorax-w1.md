---
title: "세컨브레인 / PKM: Obsidian ‘Vault Graph MCP’와 전용 메모리 라이터 ‘MemoraX W1’ — 에이전트에 내 지식 그래프를 안전하게 열고, 무엇을 기억할지 학습시키는 법"
date: 2026-12-25T06:55:00+09:00
category: "세컨브레인 / PKM"
slug: "obsidian-vault-graph-mcp-memorax-w1"
summary: "에이전트와 개인 지식 관리(PKM)를 묶는 두 가지 실용 해법이 주목받고 있다. 첫째, Obsidian 공식 커뮤니티 플러그인 ‘Vault Graph MCP’는 로컬·읽기 전용으로 볼트의 링크 그래프(허브·고아 노트·노트 간 연결 경로)만 Claude Code·Cursor·Codex에 노출해 볼트 손상 위험을 원천 차단한다. 둘째, 12월 22일 arXiv에 공개된 ‘MemoraX W1’(Qwen3.5-9B 기반)은 프롬프트에만 의존하던 기존 메모리 추출을 2단계 강화학습(RL) 전용 라이터 모델로 대체해 추적 가능한 구조화 기억을 저비용으로 만든다."
---

## 한줄 요약
지난번 저장하신 **Obsidian + 에이전트 메모리 신선도** 흐름과 맞물리는 두 가지 소식이다. 에이전트가 내 노트를 망가뜨리지 않고 그래프 구조만 읽게 하는 **Vault Graph MCP**와, 장기 에이전트가 ‘무엇을 어떻게 기억할지’를 아예 전용 모델로 학습시킨 **MemoraX W1**이 나란히 나왔다([Obsidian Forum](https://forum.obsidian.md/t/vault-graph-mcp-let-claude-code-cursor-or-codex-read-the-link-graph-of-your-vault-local-read-only/122895), [arXiv:2612.37536, 12/22](https://arxiv.org/abs/2612.37536)).

## 1) Obsidian ‘Vault Graph MCP’ — 읽기 전용 링크 그래프 창구
- Obsidian 커뮤니티 디렉터리에 등재된 오픈소스·무료 플러그인으로, Claude Code·Cursor·Codex 같은 에이전트에 **볼트의 링크 그래프만 로컬·읽기 전용(read-only)으로 열어 준다.**
- 에이전트는 “이 노트를 참조하는 노트가 무엇인가”, “두 노트가 어떤 경로로 이어져 있나”, “연결이 몰린 허브 노트와 끊긴 고아(orphan) 노트는 무엇인가”를 질의할 수 있다.
- 볼트 파일 수정 권한을 아예 빼 두었기 때문에, 에이전트가 마크다운을 덮어쓰거나 깨뜨릴 걱정 없이 기존 RAG·검색 위에 **지식 구조 탐색 레이어**만 안전하게 얹을 수 있다.

## 2) ‘MemoraX W1’ — 프롬프트 대신 RL로 훈련한 전용 메모리 라이터
- 12월 22일 arXiv에 공개된 **MemoraX-Text-Writer-1.0(MemoraX W1)**은 장기 기억 시스템의 병목인 ‘메모리 기록기(memory writer)’를 범용 LLM 프롬프트에 맡기지 않고 **Qwen3.5-9B 기반 전용 모델**로 분리했다.
- 모든 기억을 **통일된 5-필드 프로토콜**로 구조화해 출처 추적 가능성을 확보했고, SFT 이후 2단계 강화학습(RL)을 적용했다. 1단계는 후속 질의응답 품질을 극대화한 **Quality Writer**, 2단계는 출력 길이 페널티 비중을 높여 메모리 토큰 비용을 줄인 **Efficient Writer**를 만든다.

## PKM 실무 시사점
- 세컨브레인 자동화가 성숙할수록 **읽기(구조 탐색)는 로컬·읽기 전용 MCP로 안전하게 분리**하고, **쓰기(기억 추출·압축)는 거대 모델 프롬프트 대신 작고 규칙적인 전용 라이터로 비용과 일관성을 통제**하는 아키텍처가 표준으로 자리 잡고 있다.
