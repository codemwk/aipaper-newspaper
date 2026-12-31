---
title: "AI 트레이딩: MT5 지원 터미널 ‘OpenTerm’ 2.11 — 설명만으로 AI가 Pine 지표를 만들고 적용 전 검토"
date: 2027-01-01T07:08:58+09:00
category: "AI 트레이딩"
slug: "openterm-211-mt5-ai-pine-indicator"
summary: "MetaTrader 5와 cTrader, Bybit, Binance 계좌를 지원하는 오픈소스 터미널 OpenTerm에 AI 지표 생성 기능이 추가됐다. 휴대폰에서 차트 그림을 수정하는 기능과 스크립트 보안 수정도 포함됐다."
---

## 한줄 요약
오픈소스 트레이딩 터미널 **OpenTerm**이 12월 31일 오후(KST) 2.11.0을 공개했다. OpenTerm은 Linux, macOS, Windows에서 MetaTrader 5, cTrader, Bybit, Binance 계좌를 하나의 앱으로 다루는 AGPL-3.0 프로젝트다.

## 주요 변경
- **AI 지표 생성:** 원하는 지표를 말로 설명하면 연결해 둔 AI 에이전트가 Pine 스크립트를 작성한다. OpenTerm이 오류를 검사해 최대 세 번 에이전트에게 돌려주고, 사용자는 편집기에 들어가기 전에 결과를 읽는다.
- **AI 수정:** 기존 스크립트의 오류를 고칠 때는 변경 내용을 목록으로 먼저 보여주며, 사용자가 적용하거나 버릴 수 있다. AI 기능은 데스크톱 앱에서만 제공된다.
- **모바일 동기화:** 휴대폰에서 차트에 그린 그림을 옮기거나 잠그고 숨길 수 있다. 한 기기에서 위치를, 다른 기기에서 색을 바꿔도 두 변경이 합쳐진다. 휴대폰에서 새로 그린 그림은 작업 공간에 추가되지 않는다.
- **보안 수정:** Pine 스크립트의 버전 표시줄에 추가 문구가 있으면 Pine이 아닌 JavaScript로 실행될 수 있던 문제를 막았다. 개발자는 업데이트를 요청했다.

## 의미
AI가 만든 지표를 **사용자가 확인한 뒤에만 편집기로 옮기는 절차**를 갖췄다. 개발자도 자동 검사가 찾는 것은 코드 오류이지 매매 아이디어의 오류가 아니라고 밝힌다. 아직 GitHub 별이 수십 개에 불과한 초기 프로젝트이고, Windows 배포 파일에는 서명이 없으므로 실계좌에 연결하기 전에는 데모 계좌에서 확인하는 편이 안전하다.

## 출처
- [GitHub — OpenTerm v2.11.0](https://github.com/cyenite/OpenTerm/releases/tag/v2.11.0)
- [GitHub — cyenite/OpenTerm](https://github.com/cyenite/OpenTerm)
