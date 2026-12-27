---
title: "AI 자동화: Google ‘Antigravity Apps’ — 채팅에서 로그인·데이터베이스까지 갖춘 웹앱을 Cloud Run에 바로 배포"
date: 2026-12-28T07:04:09+09:00
category: "AI 자동화"
slug: "google-antigravity-apps-cloud-run"
summary: "Google이 Antigravity의 원격 에이전트가 만든 풀스택 웹앱을 Google Cloud Run에 직접 배포하는 기능을 출시했다. 적격 개인 계정은 카드 없이 최대 10개 앱을 무료로 호스팅할 수 있지만 대상 조건이 까다롭다."
---

## 한줄 요약
Google Antigravity가 12월 26일(미국 시간) **Antigravity Apps**를 선보였다. 클라우드에서 실행되는 Remote Agents가 프런트엔드와 백엔드를 만들고 **Google Cloud Run**에 배포해 공개 HTTPS 주소를 돌려준다([AI Model DB](https://aimodeldb.com/news), [Flavio Copes](https://flaviocopes.com/antigravity-apps/)).

## 대화 안에서 함께 설정되는 것
- Node.js, Python, Go 앱 호스팅과 Firestore 문서 데이터베이스, Firebase 기반 Google 로그인, 필요 시 PostgreSQL 개발용 데이터베이스를 지원한다.
- Firestore 접근 규칙은 기본적으로 로그인한 사용자 범위로 생성된다. Google Maps와 Drive, Sheets, Calendar 등 일부 Workspace API도 연결할 수 있다.
- 같은 대화에서 수정을 요청하면 기존 서비스에 다시 배포한다.

## 무료 조건과 제한
- **대상:** 개인 Google AI Pro 또는 Ultra 계정. 무료 계정과 회사·학교용 Workspace 계정은 아직 제외된다.
- **무료 Starter Tier:** 신용카드 없이 최대 10개 앱을 운영하며 고정 만료일이 없다. 이 10개는 지원되는 다른 Google 도구와 공유한다.
- **까다로운 자격:** 현재 또는 과거에 유료 Google Cloud 결제 계정이 있었던 계정은 무료 프로젝트를 받을 수 없다. 이 경우 일반 결제 프로젝트로 배포해야 한다.
- 무료 앱은 단일 리전에서 서비스당 최대 인스턴스 1개로 실행되고, 사용하지 않으면 0으로 줄어든다.

## 의미
AI 코딩 도구의 경쟁 범위가 코드 작성에서 **호스팅·인증·데이터 저장을 포함한 서비스 공개**로 넓어졌다. 개인용 내부 도구나 시제품을 빠르게 띄우기에는 편리하지만, 실제 사용자를 받기 전에는 접근 규칙과 사용량 한도를 직접 확인해야 한다.
