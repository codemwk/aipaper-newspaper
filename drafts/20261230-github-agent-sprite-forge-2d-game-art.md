---
title: "GitHub 트렌드: ‘Agent Sprite Forge’ — AI 에이전트가 2D 게임 캐릭터·동작·지도까지 만들고 이번에는 온몸으로 숨 쉬는 대기 동작 추가"
date: 2026-12-30T07:15:05+09:00
category: "GitHub 트렌드"
slug: "github-agent-sprite-forge-2d-game-art"
summary: "오늘 GitHub 트렌딩에 오른 Agent Sprite Forge는 코딩 에이전트용 기술 모음으로, 설명을 게임 엔진에 넣을 수 있는 2D 에셋으로 바꾼다. 새 버전은 영상 없이 캐릭터의 자연스러운 대기 동작을 그린다."
---

## 한줄 요약
**Agent Sprite Forge**가 오늘 GitHub 일간 트렌딩 상단에 올랐다. 이 MIT 라이선스 프로젝트는 Claude Code, Codex, Grok, Antigravity에 설치해 사용자의 요청을 2D 게임의 캐릭터, 동작, 지도, 그리고 브라우저에서 실행되는 게임으로 만든다([GitHub](https://github.com/0x0funky/agent-sprite-forge)).

## 주요 내용
- **사용 방식:** Codex, Grok, Antigravity는 각각 혼자 작업할 수 있다. Claude Code는 연출을 맡지만 그림을 그리지 못해 다른 도구가 필요하다. 프로젝트는 별도 API 키 없이 AI 구독으로 사용할 수 있다고 설명한다.
- **결과물:** PNG 프레임, Godot 4용 파일, 충돌 정보가 있는 지도, 실행 가능한 단일 HTML 게임 등으로 내보낸다.
- **1.2.0 변화:** 12월 30일 03시 39분(KST)에 나온 버전은 완성된 캐릭터 그림과 설명만으로 온몸이 숨 쉬는 대기 동작을 만든다. 얼굴과 서 있는 발은 모든 프레임에서 유지하고 목도리나 꼬리는 조금 늦게 따라 움직인다.
- **1.2.1 변화:** 뒤이은 수정판은 기여자 9명이 보낸 개선 21건을 담았으며, 캐릭터가 통과할 수 없는 문을 지도 검사에서 걸러낸다([1.2.0](https://github.com/0x0funky/agent-sprite-forge/releases/tag/v1.2.0), [1.2.1](https://github.com/0x0funky/agent-sprite-forge/releases/tag/v1.2.1)).

## 의미
이미지 한 장을 잘 만드는 것과 게임에 넣을 수 있는 에셋을 만드는 것은 다르다. 이 프로젝트는 **프레임 간 일관성, 지도 충돌, 엔진 형식**처럼 생성 이후에 필요한 작업을 에이전트의 절차로 묶었다. 개발자도 손과 얼굴은 사람이 직접 확인해야 한다고 적었고, 시연 게임 HUNDRED BONES의 코드와 그림은 저장소 라이선스에 포함되지 않는다.
