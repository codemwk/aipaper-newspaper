---
title: "디자인: 피그마, ‘커넥터’를 커뮤니티에서 찾게 했다 — 고객 리서치·제품 데이터·티켓·PR을 피그마 에이전트로 끌어오고, 결과를 다시 원래 도구로 보낸다. 사내 MCP 서버용 IP 허용 목록도 공개"
date: 2026-12-15T07:00:00+09:00
category: "디자인 / UI·UX"
slug: "figma-connectors-community"
summary: "피그마가 12/14 두 가지를 내놨다. 첫째, 피그마 에이전트에 외부 도구 맥락을 넣어 주는 ‘커넥터’를 Figma Community에서 검색·설치할 수 있게 했다. Design·FigJam·Slides·Specs·Make 어디서든 고객 리서치, 제품 데이터, 팀 논의, 티켓, PR을 끌어와 작업에 반영하고, 업데이트를 원래 도구로 돌려보낼 수 있다. 둘째, 피그마의 외부 발신 IP 대역을 공개해 IP로 접근을 막아 둔 GitHub Enterprise Cloud나 사내 커스텀 MCP 서버에도 피그마 에이전트·Make가 연결되게 했다. 12/10 ‘에이전트가 프로토타입 연결’ 업데이트의 후속 작업이다."
---

## 한줄 요약
피그마 에이전트가 **캔버스 밖 정보**를 읽기 시작했다. 디자인 결정의 근거(리서치·데이터·티켓)를 손으로 옮겨 붙이던 일이 줄어든다([Figma 릴리스 노트, 12/14](https://www.figma.com/release-notes/)).

## 1. 커뮤니티에서 커넥터 찾기
- 커넥터 = 외부 서비스의 맥락을 피그마 에이전트 대화에 넣어 주는 연결(내부적으로 MCP 기반).
- 이제 **Figma Community**에서 ‘추천 커넥터’를 검색하고, 페이지의 *Try in*으로 원하는 파일에 바로 붙인다. 처음이면 해당 서비스에 로그인.
- 파일 안 에이전트 채팅에서도 **+ → Connectors → Manage**로 추가 가능.
- 쓰임새(피그마 설명): 고객 리서치, 제품 데이터, 팀 논의, 프로젝트 티켓·PR을 끌어와 화면을 만들고, **결과 업데이트를 원래 도구로 회신**.

## 2. 피그마 발신 IP 허용 목록
IP로 접근을 막아 둔 사내 서비스에 피그마를 붙일 수 있게 됐다. 피그마가 이 IP 대역을 쓰는 경우:
| 용도 | 예 |
|---|---|
| 소스 코드 연결 | Figma Make·코드 레이어의 Git 요청(GitHub Enterprise Cloud 등) |
| MCP 커넥터 요청 | 피그마 에이전트·Make의 추천·**커스텀** 커넥터 호출 |
| 웹훅 전송 | 재시도 포함 |
| 샌드박스 요청 | 에이전트·Make에 인터넷 읽기/쓰기 허용한 도메인 |
- 모든 요금제에서 사용 가능.

## 흐름으로 보면
- 12/4 에이전트에 영상 첨부 → 12/10 에이전트가 프레임을 연결해 프로토타입 제작, 외부 에이전트(Codex·Cursor)도 MCP로 프로토타입 편집 → 12/14 **외부 맥락 유입 + 사내망 연결**. 피그마가 ‘그리는 도구’에서 **‘제품 정보가 모이는 작업대’**로 자리를 옮기는 중이다.

## 실무 팁
- 사내 디자인 시스템을 MCP 서버로 노출해 둔 팀(예: 12/14호 여기어때 YDS MCP 같은 구조)이라면, 이번 IP 허용 목록으로 **피그마 에이전트가 그 서버를 직접 참조**하게 만들 수 있다.
- 커넥터는 외부 데이터에 쓰기 권한까지 가질 수 있다. 처음엔 읽기 위주 커넥터부터, 회신(쓰기)은 팀 규칙을 정한 뒤 켜는 편이 안전하다.

## 출처
- [Figma Release Notes — Discover connectors in the Community / Allow Figma's Outbound IP Addresses (12/14)](https://www.figma.com/release-notes/)
- [UX News — Figma Adds Agent-Built Prototypes and Motion Variables (12/11)](https://ux-news.com/figma-agent-prototyping-motion-variables/)
