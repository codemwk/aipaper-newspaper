---
title: "디자인: Figma 에이전트가 ‘프로토타입 연결’까지 — 화면 몇 장 고르고 “예매 흐름으로 이어줘” 하면 연결선이 생긴다. Codex·Cursor도 MCP로 프로토타입을 읽고 고치고, 모션 변수로 전환 속도까지 통일"
date: 2026-12-11T07:05:00+09:00
category: "디자인/UI·UX"
slug: "figma-agent-prototyping-mcp"
summary: "Figma가 12/10 프로토타이핑 업데이트를 냈다. Figma 에이전트가 선택한 프레임들을 말 한 줄로 인터랙티브 프로토타입으로 연결하고, 기존 연결을 수정하고, On/Off처럼 클릭하면 바뀌는 인터랙티브 컴포넌트 세트를 만든다. Figma MCP로는 Codex·Cursor 같은 외부 에이전트가 프로토타입 연결을 만들고 읽고 고친 뒤 그 인터랙션을 코드로 옮길 수 있다. 전환의 길이·이징·지연을 변수(Timing·Easing)로 관리하는 기능과, 모션 인스턴스를 트리거 없이 자동 재생·반복하는 기능도 추가됐다. 에이전트 사용은 AI 크레딧을 쓴다."
---

## 한줄 요약
지금까지 AI는 Figma에서 **‘화면’을 그렸다.** 이번엔 화면과 화면 **사이**, 즉 사용자가 어떻게 이동하는지(플로우)를 맡기 시작했다([Figma 릴리스 노트](https://www.figma.com/release-notes/)).

## 무엇이 바뀌었나 (12/10)
- **에이전트로 프로토타입 연결:** 프레임을 여러 개 선택 → Agents → “이벤트 선택부터 결제 확인까지 예매 흐름으로 연결해줘.” 에이전트가 연결선과 인터랙션을 넣고, Prototype 탭에서 확인·미리보기. Prototype 탭의 ‘Prototype with agent’ 버튼으로도 연다([도움말](https://help.figma.com/hc/en-us/articles/24004778051479-Prototype-with-the-Figma-agent)).
- **기존 프로토타입 고치기:** “티켓 선택 화면의 Next 버튼을 결제 화면으로” 같은 수정 지시.
- **인터랙티브 컴포넌트 세트 생성:** “On/Off 토글을 만들고 클릭하면 바뀌게” — 변형(variant)과 ‘Change to’ 인터랙션까지 한 번에.
- **모션 변수:** 전환의 **길이·이징·지연**을 Timing·Easing 변수로 지정. “우리 팀 모션 변수를 이 흐름 전환에 적용해줘”로 일괄 통일.
- **자동 재생·반복:** 모션 인스턴스를 프로토타입에 넣으면 트리거 없이 재생·반복.
- **MCP:** Codex·Cursor 등 외부 에이전트가 Figma MCP로 연결된 프로토타입을 **생성·읽기·수정**하고, 그 인터랙션을 코드베이스의 코드로 번역. Figma가 공개한 MCP 스킬 가이드에 프로토타이핑용 참조 문서도 올라왔다([figma/mcp-server-guide](https://github.com/figma/mcp-server-guide)).

## 알아둘 점
- Starter·Professional·Education·Organization·Enterprise 요금제, **편집 권한**이 필요하고 프롬프트마다 AI 크레딧이 든다.
- 12/3엔 ChatGPT 안에서 Figma 캔버스를 여는 기능, 12/4엔 에이전트에 MP4 영상(최대 50MB) 첨부가 나왔다 — 한 달 사이 에이전트의 입력(영상)·작업 공간(ChatGPT)·출력(플로우)이 모두 넓어졌다.

> 지난번 저장하신 Figma Agent와 이어지는 소식 — 정적 화면 생성에서 ‘이동 경로와 모션’까지 에이전트의 범위가 넓어졌다.

## 왜 중요한가
- 디자이너가 가장 귀찮아하는 반복 작업 중 하나가 **연결선 긋기와 전환 값 맞추기**다. 이걸 말로 맡기고, 모션을 변수로 묶으면 ‘디자인 시스템’이 색·글꼴을 넘어 **움직임**까지 커버한다.
- MCP로 프로토타입이 코드 에이전트에 그대로 읽히면, “화면은 Figma, 동작은 개발자가 다시 해석”하던 손실 구간이 줄어든다.

## 출처
- [Figma 릴리스 노트 — Prototype with more creative control (12/10)](https://www.figma.com/release-notes/)
- [Figma Help — Prototype with the Figma agent](https://help.figma.com/hc/en-us/articles/24004778051479-Prototype-with-the-Figma-agent)
- [GitHub — figma/mcp-server-guide (figma-add-prototyping 스킬)](https://github.com/figma/mcp-server-guide/blob/main/skills/figma-add-prototyping/references/interactivity-api.md)
