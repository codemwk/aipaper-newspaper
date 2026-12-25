---
title: "세컨브레인 / PKM: 할 일 앱 Things 3.26, MCP 공개 베타 출시 — 로컬(읽기·쓰기)과 클라우드(쓰기 전용)를 분리한 ChatGPT·Claude 연동"
date: 2026-12-26T06:52:00+09:00
category: "세컨브레인 / PKM"
slug: "things-3-26-mcp-local-cloud-split"
summary: "애플 2026 ‘올해의 Mac 앱’으로 꼽힌 인기 할 일 관리 앱 Things(Cultured Code)가 Things 3.26 업데이트와 함께 MCP(Model Context Protocol) 공개 베타를 열었다(TechCrunch, 12/24). 눈에 띄는 점은 로컬과 클라우드 두 개의 MCP 서버를 분리한 보안 설계다. Mac 로컬 서버는 노트·목록 읽기까지 전면 허용하는 반면, 모바일 ChatGPT·Claude·Grok에서 쓰는 클라우드 서버는 ‘쓰기·추가 전용’으로 막아 개인 할 일 데이터 노출을 차단했다."
---

## 한줄 요약
애플 생태계의 대표적 GTD·할 일 앱 **Things**가 **Things 3.26**에서 **MCP(Model Context Protocol) 공개 베타**를 출시하며 ChatGPT·Claude·Grok 등 외부 AI 에이전트와 직접 연동된다([TechCrunch, 12/24](https://techcrunch.com/2026/12/24/popular-to-do-app-things-now-works-with-chatgpt-and-claude/)).

## 왜 ‘로컬 vs 클라우드’ 이중 MCP로 나눴나
- **Mac 로컬 MCP 서버(전체 접근):** Mac에서 실행되는 로컬 서버는 Claude·ChatGPT 등 데스크톱 AI 앱이 Things를 열고 기존 프로젝트·노트·체크리스트를 **조회(read)**한 뒤 항목을 추가·정리·완료 추적하는 전체 권한을 준다.
- **클라우드 MCP 서버(쓰기 전용·읽기 차단):** 외출 중 모바일 ChatGPT·Claude·Grok 앱이나 백그라운드 에이전트(ChatGPT Dot 등)에서 할 일을 던져 넣을 때 쓰는 클라우드 서버는 **기존 데이터를 읽지 못하도록 의도적으로 차단**했다. 새 할 일·프로젝트 생성과 입력만 허용해 클라우드 경유 프라이버시 리스크를 최소화한 설계다.

## PKM·생산성 생태계 관점의 시사점
- Todoist·Notion·Asana·ClickUp에 이어 보수적인 설계 철학으로 유명한 Cultured Code까지 MCP를 채택하면서, 생산성 앱이 자체 AI 챗봇을 억지로 끼워 넣는 대신 **“데이터의 신뢰할 수 있는 저장소로 남고, 에이전트 인터페이스는 MCP로 개방”**하는 패턴이 표준으로 굳어지고 있다.
- 특히 ‘모바일/클라우드 에이전트는 캡처(쓰기)만 허용, 깊은 맥락 조회는 로컬에서만’이라는 권한 분리는 옵시디언·개인 PKM 에이전트 설계에도 그대로 참고할 만한 안전한 패턴이다.
