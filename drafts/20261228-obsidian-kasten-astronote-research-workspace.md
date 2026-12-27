---
title: "세컨브레인 / PKM: Obsidian 새 플러그인 ‘Kasten’과 ‘Astronote’ — 볼트 대시보드와 PDF 근거 추적으로 AI 답변을 원본 노트에 묶다"
date: 2026-12-28T07:02:04+09:00
category: "세컨브레인 / PKM"
slug: "obsidian-kasten-astronote-research-workspace"
summary: "Obsidian 커뮤니티에 무료 오픈소스 데스크톱 플러그인 두 개가 소개됐다. Kasten은 홈·링크 그래프·프로젝트 보드·AI 비서를 한 탭에 모았고, Astronote는 PDF 그림으로 되돌아가는 링크와 줄 단위 수정 검토를 제공한다."
---

## 한줄 요약
12월 25~27일(KST) Obsidian 포럼에 볼트를 연구·작업 공간으로 바꾸는 무료 오픈소스 플러그인 두 개가 공개됐다. 공통점은 AI의 답을 **출처 노트와 원본 자료에 연결**한다는 것이다.

## Kasten: 볼트 전체를 한 탭에서
12월 27일 00시 47분(KST)에 올라온 **Kasten**은 오늘의 데일리 노트, 최근 수정 노트, 많이 인용된 노트, 아무 노트도 연결하지 않는 고립 노트를 홈에 보여준다. 그래프는 최대 2,000개 노트까지 볼 수 있고, 폴더를 프로젝트로 삼아 보드와 타임라인을 만든다. 질문하면 관련 노트를 찾아주며, Ollama·llama.cpp 로컬 모델이나 Claude Code를 연결하면 출처 링크가 달린 답을 쓴다([Obsidian Forum](https://forum.obsidian.md/t/123400)).
- Obsidian 1.15.1 이상이 필요하다. 작성자는 macOS에서 사용했고 Linux 테스트는 했지만 Windows는 시험하지 않았다.
- 기본 상태에서는 외부 전송이나 프로그램 실행이 없으며, 인터페이스는 영어와 프랑스어다.

## Astronote: 논문·PDF 연구용 사이드바
**Astronote**는 PDF의 그림이나 수식을 둘러 질문하고, 답변 아래 링크를 눌러 원래 페이지로 돌아갈 수 있게 한다. Codex, Claude Code, Antigravity, Kimi CLI 세션을 프로젝트별로 찾아 이어갈 수 있고 로컬 Ollama 모델도 지원한다([Obsidian Forum](https://forum.obsidian.md/t/123315)).
- 권한은 채팅 전용부터 전체 접근까지 5단계이며, 새로 설치하면 읽기 전용·계획 모드가 기본이다.
- 확인 모드에서는 쓰기 전에 줄 단위 변경 내용을 보여준다. 단, 외부 CLI가 직접 수행하는 파일 작업은 해당 CLI가 관리한다.
- 한국어를 포함한 8개 UI 언어를 지원한다.

## 고르는 기준
흩어진 노트를 한눈에 정리하려면 Kasten, 논문과 코딩 에이전트 대화를 근거 있는 연구 노트로 옮기려면 Astronote가 맞다.
