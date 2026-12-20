---
title: "사람과 에이전트가 같은 마크다운 볼트에 함께 쓰는 ‘Vaultite’ — Obsidian 볼트를 그대로 열고, 노트마다 ‘사람이 씀·AI가 씀·함께 씀·검토함’ 작성자 표시, 앱 안에 Claude Code·Codex 터미널"
date: 2026-12-21T07:04:00+09:00
category: "세컨브레인 / PKM"
slug: "vaultite-obsidian-compatible-agent-vault"
summary: "12월 18일 Product Hunt에 공개된 Vaultite는 데이터베이스 없이 평범한 마크다운 파일 폴더를 노트로 쓰는 무료 오픈소스(Apache-2.0) 지식 베이스다. 기존 Obsidian 볼트를 그대로 열 수 있고, 점검한 커뮤니티 플러그인 126개 중 105개가 동작한다고 밝힌다. Claude Code·Codex와 MCP 클라이언트가 같은 볼트를 읽고 쓰며, 각 노트에는 사람이 썼는지 AI가 썼는지를 구분하는 작성자 속성이 붙는다."
---

## 한줄 요약
**Vaultite**는 “당신과 AI가 함께 쓰는 세컨드 브레인”을 표방하는 로컬 마크다운 지식 베이스로, 12월 18일 Product Hunt에 공개됐다([Fresh Weights, 12/18 공개](https://freshweights.com/launch/vaultite-local-markdown-knowledge-base-humans-and-agents-write-together/); [Vaultite 공식 사이트](https://vaultite.com/)). GitHub 스타는 12월 21일 확인 기준 **291개**다.

## 기본 구조
- **파일만 있고 데이터베이스는 없다:** 볼트는 마크다운 파일 폴더이며, 다른 마크다운 앱으로 열거나 grep·iCloud 동기화·git 관리를 할 수 있다.
- **Obsidian 호환:** 기존 Obsidian 볼트를 열면 노트·링크·속성·단축키가 그대로 넘어온다. Obsidian 플러그인 애드온을 쓰면 점검한 커뮤니티 플러그인 **126개 중 105개**(Dataview, Templater, Tasks, Excalidraw, Kanban 등)가 동작한다.
- **모든 것이 플러그인:** 파일 트리까지 플러그인이며 수정하면 즉시 다시 불러온다. 에이전트에게 플러그인 작성을 맡길 수도 있다.
- Mac·Windows·Linux·웹·Android에서 쓸 수 있고 iPhone 앱은 준비 중이다. 계정·텔레메트리는 없다.

## 에이전트와 함께 쓰기
- **공통 작업 통로:** Claude Code·Codex와 모든 MCP 클라이언트가 CLI `vau`, MCP, HTTP를 통해 같은 작업 집합을 쓴다. 예: `claude mcp add vaultite -- vau mcp`.
- **앱 안의 터미널:** Claude Code·Codex를 Vaultite 안의 터미널에서 바로 돌릴 수 있고, 이들은 볼트를 이미 알고 있다.
- **폰에서도:** ChatGPT·Claude·Muse·Grok Bot 같은 웹·모바일 AI 앱은 Vaultite Cloud 릴레이나 직접 만든 터널을 통해 볼트에 연결한다.

## 핵심: 누가 썼는지 남기는 작성자 표시
공식 사이트는 노트마다 네 가지 작성자 상태를 보여 준다.
- **Human:** 내가 썼다
- **AI:** 에이전트가 썼다
- **Mixed:** 나와 에이전트가 함께 썼다
- **Reviewed:** 에이전트가 쓴 노트를 내가 확인했다

이 표시는 보기 좋게 표현된 **일반 마크다운 속성**일 뿐이라, 원하는 이름으로 바꾸거나 직접 정의할 수 있다.

## 실전 시사점
지난번 저장하신 **Obsidian + 에이전트 메모리** 흐름과 이어지는 소식이다. 에이전트가 볼트에 글을 쓰기 시작하면 “이 문장은 내가 쓴 건가, AI가 쓴 건가, 내가 검토했나”를 구분하기 어려워진다. Vaultite의 작성자 표시는 이 문제를 **별도 시스템이 아니라 노트 앞머리 속성**으로 해결하려는 시도다. 기존 Obsidian 볼트를 복사해 시험 삼아 열어 보고, AI가 쓴 노트에 Reviewed 표시를 붙이는 검토 습관을 들여 볼 만하다. 다만 여러 에이전트가 동시에 수정할 때의 충돌 처리는 아직 확인이 필요한 부분이다.
