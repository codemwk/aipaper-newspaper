---
title: "Sketch 공동 창업자들, 무료 Mac AI 디자인 앱 ‘Elyx’ 정식 출시 — 일반 텍스트(.elyx)로 Git 관리하고 Claude Code·Codex가 캔버스 직접 편집"
date: 2026-12-20T07:11:00+09:00
category: "디자인 / UI·UX"
slug: "elyx-mac-sketch-founders"
summary: "Sketch 공동 창업자 Pieter Omvlee와 Emanuel Sá가 만든 에이전트 시대용 무료 Mac 디자인 앱 ‘Elyx’가 12/17 베타를 마치고 정식 출시됐다. 별도 AI 요금제 없이 사용자가 이미 결제 중인 ChatGPT·Claude 구독을 그대로 연결해 캔버스에서 ⌘J로 선택 요소를 지시해 수정하며, 미세 조정은 기존처럼 드래그로 끝낸다. 핵심은 모든 디자인을 일반 텍스트(.elyx) 파일로 저장해 앱 소스코드와 같은 Git 저장소에서 관리하고, 무료 플러그인으로 Claude Code·Codex가 Elyx 앱이 닫혀 있어도 디자인을 읽고 편집할 수 있게 한 점이다."
---

## 한줄 요약
벡터 디자인 툴의 원조 격인 **Sketch 공동 창업자 Pieter Omvlee와 Emanuel Sá**가 에이전트 시대를 겨냥한 무료 Mac 디자인 앱 **Elyx**를 12월 17일 정식 출시했다. 디자인 파일을 일반 텍스트(`.elyx`)로 저장해 코드와 함께 Git으로 관리하는 접근이 돋보인다([9to5Mac, 12/17](https://9to5mac.com/2026/12/17/elyx-for-mac-sketch-creators/), [Elyx Launch](https://elyx.design/updates/launch)).

## 어떻게 작동하나
- **기존 AI 구독 그대로 사용:** Elyx 자체가 별도 토큰 요금을 받지 않고, 사용자가 이미 쓰고 있는 **ChatGPT 또는 Claude 구독**과 연결된다.
- **선택 → ⌘J → 직접 드래그:** 캔버스에서 버튼 등 요소를 고른 뒤 `⌘J`를 눌러 “이 버튼을 더 눈에 띄게 만들어 줘”라고 지시하면, 열려 있는 파일과 선택 영역 컨텍스트가 함께 에이전트에 전달된다. 픽셀 몇 개만 옮기고 싶을 때는 프롬프트 대신 그냥 마우스로 드래그하면 된다.
- **평문(`.elyx`) + Git 통합:** 모든 변경 사항은 Mac 로컬의 일반 텍스트 `.elyx` 파일에 저장된다. 앱 소스코드 바로 옆에 두고 Git으로 디자인과 코드의 변경 이력을 한 번에 추적·리뷰할 수 있다.
- **헤드리스 에이전트 연동:** Elyx가 무료로 제공하는 플러그인을 붙이면 **Claude Code와 Codex가 Mac 앱이 닫혀 있는 상태에서도 `.elyx` 디자인을 읽고 편집**한다. Codex Mac 앱 안에서는 ‘Open in ChatGPT → Elyx canvas’ 메뉴로 캔버스를 바로 띄워 볼 수도 있다.

## 왜 중요한가
> 지난번 저장하신 DESIGN.md·에이전트가 읽는 디자인 시스템 흐름과 맞닿아 있는 소식입니다.

Figma·Webflow·Framer가 클라우드 캔버스 위에 MCP와 플러그인을 얹는 방향이라면, Elyx는 아예 **파일 포맷 자체를 Git 친화적 평문으로 내려놓아 ‘코드 저장소 안의 디자인’**을 택했다. 디자이너는 네이티브 Mac 캔버스에서 손으로 마감하고, 코딩 에이전트는 같은 텍스트 파일을 직접 읽고 고치는 워크플로가 별도 익스포트 없이 한 폴더에서 돌아간다.
