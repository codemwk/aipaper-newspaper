---
title: "GitHub 주간 급상승: 코딩 에이전트를 폰에서 조종하는 ‘t3code’(10.4만 스타)와 주머니 속 DeepSeek Harness ‘dsh-Go’(6.3만 스타)"
date: 2026-12-19T07:07:00+09:00
category: "GitHub 트렌드"
slug: "github-t3code-dsh-go-mobile-agents"
summary: "12월 셋째 주 GitHub AI 에이전트 트렌드의 중심은 ‘모바일·원격 제어판’이다. TypeScript 기반 오픈소스 제어판 pingdotgg/t3code(104,856 스타, MIT)는 이미 구독 중인 Claude Code·Codex·OpenCode·Grok Build·ACP 에이전트를 데스크톱·웹·iOS/Android 앱 한곳에서 통합 제어하고 Git worktree·원버튼 PR·Tailscale 원격 접속을 제공한다. Dart 기반 안드로이드 클라이언트 ccch1mneyyy/dsh-Go(63,527 스타, AGPL-3.0)는 DeepSeek Harness를 폰 로컬 실행 또는 PC 원격 제어로 옮겨 주간 1.6만 이상 스타가 몰렸다."
---

## 한줄 요약
코딩 에이전트를 여러 개 동시에 돌리는 시대가 되자, GitHub의 관심은 **“책상을 떠나서도 폰으로 에이전트 작업을 승인·전환하는 통합 제어판”**으로 쏠리고 있다([pingdotgg/t3code](https://github.com/pingdotgg/t3code), [ccch1mneyyy/dsh-Go](https://github.com/ccch1mneyyy/dsh-Go)). *(지난번 저장하신 `LYIO`·`orca`·DeepSeek Harness 멀티에이전트 운영 흐름과 이어지는 소식이다.)*

## 1. pingdotgg/t3code (104,856 스타 · MIT)
- **무엇을 해결하나:** Claude Code, Codex, OpenCode, Grok Build, Antigravity, Kiro, Pi, Muse Code 및 모든 ACP 호환 에이전트를 **하나의 빠른 인터페이스**로 묶어 준다. 토큰을 재판매하지 않고 **내 컴퓨터에 이미 로그인해 둔 기존 구독**을 그대로 구동한다.
- **핵심 UX:** 데스크톱에서 스레드를 시작한 뒤 자리를 비워도 **iOS·Android·웹 앱**에서 동일한 스레드를 보며 다음 명령 실행을 승인할 수 있다. 대화 도중에 모델을 바꾸거나 Claude가 하던 작업을 Codex로 넘기는 핸드오프도 지원한다.
- **실무 기능:** 스레드마다 독립된 **Git worktree**에서 작업해 충돌을 막고, diff를 확인한 뒤 버튼 한 번으로 커밋·푸시·PR 생성까지 끝낸다. 로컬 네트워크는 물론 **Tailscale**과 T3 Connect로 원격 머신의 에이전트를 붙일 수 있다.

## 2. ccch1mneyyy/dsh-Go (63,527 스타 · AGPL-3.0)
- **무엇을 해결하나:** DeepSeek Harness를 주머니 속으로 옮긴 Dart 기반 안드로이드 클라이언트다.
- **두 가지 모드:** 스마트폰 자체에서 경량 작업을 로컬로 돌리거나, 집에 켜 둔 PC의 DeepSeek Harness를 원격 조종하는 리모컨으로 쓸 수 있어 주간 1.6만 개 넘는 스타를 끌어모았다.

## 트렌드 해석
예전에는 “어떤 코딩 에이전트가 똑똑한가”가 화두였다면, 이제 개발자 커뮤니티의 병목은 **에이전트 3~5개를 병렬로 굴릴 때 생기는 승인 대기·컨텍스트 전환 피로**다. 메신저나 전용 모바일 앱에서 승인 버튼만 누르고, 작업 공간은 Git worktree로 격리하는 **‘에이전트 관제실’ 패턴**이 오픈소스 표준으로 굳어지고 있다.
