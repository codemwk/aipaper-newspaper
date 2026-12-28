---
title: "디자인 / UI·UX: Codex Cloud, 아이폰에서 iOS 앱 실시간 미리보기 — 엄지손가락에 먼 버튼도 그 자리에서 옮겨 다시 확인"
date: 2026-12-29T07:00:02+09:00
category: "디자인 / UI·UX"
slug: "codex-cloud-iphone-live-app-previews"
summary: "OpenAI가 Codex Cloud에 iPhone·iPad 앱 미리보기를 추가했다. 채팅 옆 브라우저 화면에서 프로토타입을 만져볼 수 있지만, 실제 앱을 빌드하고 설치하려면 여전히 Mac과 Xcode가 필요하다."
---

## 한줄 요약
OpenAI가 12월 29일 새벽(KST) **Codex Cloud**에 iPhone·iPad 앱의 실시간 미리보기를 추가했다. 아이폰의 ChatGPT에서 앱을 설명하고, 만들어진 화면을 직접 조작한 뒤 수정을 요청할 수 있다([9to5Mac](https://9to5mac.com/2026/12/28/codex-cloud-iphone-ipad-app-previews/)).

## 사용 방식
- 데스크톱이나 모바일의 Codex Cloud에서 iOS 앱을 설명하면 채팅 옆에 미리보기가 나타난다. OpenAI는 Xcode 설정이 필요 없다고 안내했다.
- 시연에서는 스노보드 게임에 공중제비 버튼을 추가했다. 버튼이 엄지손가락에서 멀면 Codex에 위치를 옮겨 달라고 하고 다시 시험할 수 있다.
- Codex Cloud를 쓸 수 있는 ChatGPT **Plus, Pro, Business** 사용자에게 제공된다.

## 아직 Mac이 필요한 부분
미리보기는 브라우저에서 실행되며 Apple SwiftUI의 일부만 지원한다. 채팅에 있는 비공개 링크를 열어도 앱이 아이폰에 설치되지는 않는다. 네이티브 앱을 빌드하고 서명해 설치하려면 Xcode가 설치된 Mac이 필요하다.

## 제품 UI 관점의 의미
모바일 화면은 데스크톱 모니터에서 보면 괜찮아도 실제 손에서는 버튼 크기와 위치가 어색할 수 있다. 이번 기능은 **화면을 보는 기기와 사용할 기기를 같게 만들어** 터치 영역을 초기 프로토타입 단계에서 확인하게 한다. 다만 브라우저 기반 미리보기이므로 최종 사용성 검토는 실제 네이티브 빌드에서 다시 해야 한다.
