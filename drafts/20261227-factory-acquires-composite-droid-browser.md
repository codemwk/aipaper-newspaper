---
title: "GitHub 트렌드: Factory, 브라우저 에이전트 ‘Composite’ 인수 — 코딩 에이전트 Droid가 Git 밖 ‘API 없는 70% 업무 도구’로 확장"
date: 2026-12-27T06:51:00+09:00
category: "GitHub 트렌드"
slug: "factory-acquires-composite-droid-browser"
summary: "지난번 저장하신 에이전트 하네스(ECC·orca·Cursor Projects) 흐름과 이어지는 소식이다. 기업가치 50억 달러급 코딩 에이전트 기업 Factory가 브라우저·데스크톱 컴퓨터 조작 스타트업 Composite(시드 560만 달러)를 인수했다(12/23 발표). 버그 수정과 배포의 70%가 API 없는 사내 대시보드·티켓·보안 콘솔에 걸쳐 있어, 코드 저장소 안에만 머무는 코딩 에이전트의 한계를 브라우저 제어로 돌파하려는 포석이다."
---

## 한줄 요약
지난번 저장하신 **에이전트 하네스(ECC·OpenHarness·orca)**와 실전 코딩 에이전트 흐름과 바로 이어지는 움직임이다. 기업용 코딩 에이전트 ‘Droid’를 만드는 **Factory**가 브라우저 자동화 스타트업 **Composite**를 인수했다([i10X, 12/24](https://i10x.ai/news/factory-acquires-composite-droid-coding-agents-browser-computer-use)). 인수 금액은 비공개다.

## 왜 코딩 에이전트가 ‘브라우저’를 사들이나
- **저장소 경계에서 멈추는 버그 수정:** Factory는 소프트웨어 버그 해결이 Git 저장소 안에서 시작하고 끝나는 경우가 드물다고 짚었다. 실제 개발·운영 현장에서는 고객이 제보한 화면을 재현하고, 사내 어드민 대시보드·티켓 시스템·보안 콘솔을 확인해야 패치를 검증할 수 있다.
- **API 없는 도구가 70%:** Composite 공동창업자 Charlie Deane은 과거 사이버 보안 자동화를 만들며 보안 분석가들이 쓰는 도구의 **약 70%에 프로그래매틱 API가 없다**는 벽에 부딪혔다고 밝혔다. 옆 브라우저 탭에 답이 떠 있는데도 LLM이 읽지 못해 멈추는 문제다.
- **Composite의 해법:** Composite는 사용자가 이미 쓰고 있는 브라우저 안에서 반복 워크플로를 학습하고, **사용자 승인하에** 실제 클릭·입력을 수행하는 크로스-브라우저 오토파일럿을 구축했다. 2025년 10월 NFDG(Nat Friedman·Daniel Gross), Menlo Ventures, Anthropic Anthology Fund 등으로부터 560만 달러 시드를 유치했고, Google·Uber·DoorDash·Tesla·Salesforce·Reddit 소속 실무자들이 사용해 왔다.

## 코딩 에이전트 시장의 새 표준
GitHub Copilot의 클라우드 자체 테스트용 컴퓨터 유즈, Claude의 클라우드 브라우저 로그인 유지 기능, 그리고 오늘 함께 다룬 오픈소스 **FlashCUA**까지—2026년 말 코딩 에이전트 하네스는 **터미널(코드 수정) + 브라우저(재현·검증·운영 콘솔)**를 한 몸으로 묶는 방향으로 수렴하고 있다. 다만 Composite의 기존 단독 브라우저 제품이 유지될지, Droid에 완전 흡수될지는 아직 발표되지 않았다.
