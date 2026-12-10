---
title: "디자인: 한국인 1인 개발자의 오픈소스 ‘Doan’ — 코딩 에이전트가 코드부터 짜지 말고, 내 저장소 안에 ‘화면 시안’을 먼저 그리게 한다. 실제 디자인 토큰으로, HTML 캔버스 파일로"
date: 2026-12-11T07:10:00+09:00
category: "디자인/UI·UX"
slug: "doan-design-in-repo"
summary: "강신혁 개발자가 만든 Doan(Apache-2.0, 맥 애플 실리콘 무료)이 12/9 Product Hunt에 올라왔다. Claude Code·Codex·Grok Build·Antigravity·GitHub Copilot에게 화면을 요청하면, 에이전트가 프로젝트의 실제 토큰 CSS를 쓴 HTML 캔버스를 저장소 안에 그린다. 사용자는 프레임·요소를 클릭해 채팅에 ‘앵커’로 찍어 지시하고, 수치를 검사하고, 프로토타입을 눌러보고, 합의가 되면 그때 구현을 맡긴다. doan check로 토큰·규칙 위반을 잡고, doan render·play로 에이전트가 자기 결과를 직접 확인한다. 아직 초기(GitHub 약 66스타)·맥 전용이다."
---

## 한줄 요약
바이브 코딩의 흔한 실패는 “일단 코드부터” 만들고 레이아웃을 고치느라 토큰과 시간을 태우는 것이다. Doan은 그 앞에 **‘디자인 합의’ 단계**를 넣는다([doan.design](https://doan.design/)).

## 어떻게 동작하나
- **시안이 저장소 안에:** 에이전트가 화면을 **HTML 캔버스 파일**로 코드 옆에 쓴다. 외부 서비스 페이지가 아니라 Git으로 버전 관리되는 파일.
- **내 디자인 시스템 그대로:** 저장소의 실제 토큰 CSS를 쓰고, 프레임마다 구현할 파일을, 요소마다 재사용할 컴포넌트를 표시한다. `document` 프리셋은 `.doan/ds/`에 토큰 그룹·컴포넌트별 캔버스로 디자인 시스템 자체를 그린다.
- **설명 대신 가리키기:** 프레임·요소·특정 지점을 클릭(Shift로 여러 개)하면 채팅에 앵커 칩으로 들어간다. 캔버스 하나에 대화 여러 개가 동시에 돈다.
- **검사·측정:** 요소의 크기·색·토큰 확인, Option으로 거리 측정.
- **에이전트의 자기 검증:** `doan check`(규칙·토큰·외부 리소스 문제), `doan render`(프레임 렌더), `doan play`(프로토타입 클릭 테스트).
- **공유:** 캔버스를 HTML 파일 하나로 내보내 저장소 없는 리뷰어도 브라우저로 본다([GitHub README](https://github.com/SinhyeokKang/doan-design)).

## 다른 도구와의 차이
- Magic Patterns·v0·Stitch는 **자기 클라우드 캔버스**에서 UI를 만든다. Doan은 **이미 쓰는 코딩 에이전트**가 **내 저장소**에, **내 토큰**으로 그린다 — 별도 계정·업로드가 없다([FounderMag](https://foundermag.co/launches/doan/)).
- 12/9 같은 날 비슷한 방향의 kitvas(Claude Code에서 내 디자인 시스템으로 화면 시안)도 나왔다. ‘에이전트용 디자인 단계’가 하나의 범주가 되는 중이다.

## 한계
- 맥(애플 실리콘) 전용, 1인 개발, 출시 시점 GitHub 50~60스타대의 초기 프로젝트. Product Hunt 당일 21위.

## 왜 중요한가
- DESIGN.md·디자인 토큰을 에이전트에게 “읽히는” 흐름(12/8호 awesome-design-md)의 다음 단계다. 읽고 끝나는 게 아니라, **토큰으로 시안을 그리고 사람이 가리켜 고친 뒤 구현**하는 루프가 로컬 파일만으로 닫힌다.
- Figma를 열 정도는 아닌 1인 제작자에게 “빠른 시각 확인 → 합의 → 구현”이라는 현실적인 순서를 준다.

## 출처
- [Doan 공식 사이트](https://doan.design/)
- [GitHub — SinhyeokKang/doan-design](https://github.com/SinhyeokKang/doan-design)
- [FounderMag — Doan launch (12/9)](https://foundermag.co/launches/doan/)
- [Product Hunt — Doan](https://www.producthunt.com/products/doan?launch=doan)
