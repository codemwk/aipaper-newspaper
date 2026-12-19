---
title: "GitHub 급상승: DeskDive v0.4 — OpenAI Skydive의 오픈소스 Rust 대안, 14~18MB 단일 바이너리·6개 MCP 도구로 Claude Code·Cursor가 데스크톱 직접 제어"
date: 2026-12-20T07:06:00+09:00
category: "GitHub 트렌드"
slug: "github-deskdive-rust-desktop-mcp"
summary: "12/15 공개된 뒤 일주일도 안 돼 약 4,000스타를 모은 ‘lymvista/DeskDive’가 12/19 v0.4.0을 냈다. OpenAI의 데스크톱 제어 도구 Skydive를 겨냥한 오픈소스(Apache-2.0/MIT) 순수 Rust 대안으로, Linux·macOS·Windows용 14~18MB 단일 바이너리 안에 6개 MCP 도구(desktop_observe, desktop_act, overlay_annotate, session_status, session_resume, session_stop)를 담았다. ‘deskdive connect <host>’ 한 줄로 Claude Code·Codex·Cursor·OpenCode에 데스크톱 화면 관찰·클릭·오버레이 주석 기능을 붙일 수 있다."
---

## 한줄 요약
이번 주 GitHub MCP 트렌드에서 가파르게 치고 올라온 **DeskDive**(`lymvista/DeskDive`)가 12월 19일 **v0.4.0**을 냈다. OpenAI의 데스크톱 제어 기능 **Skydive**의 오픈소스(Apache-2.0/MIT) 대안으로, **14~18MB 단일 Rust 바이너리**만으로 내 코딩 에이전트에 데스크톱 제어 MCP를 붙여 준다([GitHub](https://github.com/lymvista/DeskDive), [Docs](https://lymvista.github.io/DeskDive/)).

## 핵심 구조와 6개 MCP 도구
- **크로스플랫폼 단일 바이너리:** Linux·macOS·Windows를 모두 지원하며 무거운 브라우저 자동화 스택 대신 약 14~18MB Rust 바이너리로 설치(`install.sh` 또는 `cargo install`)한다.
- **딱 6개 도구로 단순화한 MCP 인터페이스:**
  - 화면 관찰·실행: `desktop_observe`, `desktop_act`
  - 시각적 안내: `overlay_annotate` (화면 위에 직접 오버레이 주석 표시)
  - 세션 제어: `session_status`, `session_resume`, `session_stop`
- **한 줄 연결:** `deskdive connect <host>` 명령으로 **Claude Code, Codex, Cursor, OpenCode** 같은 기존 코딩 에이전트 호스트에 즉시 연동된다.

## 왜 주목받나
OpenAI가 Skydive를 특정 플랫폼·구독에 묶어 확장하는 동안, 개발자 생태계에서는 **“내가 이미 쓰는 Claude Code·Cursor에서 같은 데스크톱 조작과 세션 중지/재개 제어를 쓰고 싶다”**는 수요가 크다. DeskDive는 도구 수를 6개로 압축하고 `session_stop`·`overlay_annotate`처럼 사람이 개입·감독하기 쉬운 장치를 기본 MCP 스키마에 넣어, 일주일도 안 돼 약 4,000스타를 끌어모았다.
