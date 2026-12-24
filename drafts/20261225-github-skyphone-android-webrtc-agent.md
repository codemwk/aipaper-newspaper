---
title: "GitHub 트렌드: Rust 단일 바이너리 ‘skyphone’(주간 +1,085★) — 안드로이드 화면을 WebRTC로 스트리밍해 음성·텍스트로 실시간 조작"
date: 2026-12-25T06:53:00+09:00
category: "GitHub 트렌드"
slug: "github-skyphone-android-webrtc-agent"
summary: "이번 주 GitHub AI 에이전트 급상승 순위 4위(+1,085★)에 오른 ‘qybaihe/skyphone’은 안드로이드 스마트폰 화면을 WebRTC로 ChatGPT의 Skydive 실시간 컴퓨터 유즈 엔진에 스트리밍하고, 음성이나 텍스트 명령으로 폰을 실시간 조작하는 단일 바이너리 Rust CLI다. 어제 다룬 macOS 로컬 에이전트 Skyfall과 나란히, 데스크톱을 넘어 모바일 기기까지 경량 CLI로 에이전트에 연결하는 흐름을 보여준다."
---

## 한줄 요약
이번 주 GitHub AI 에이전트 트렌딩 상위권(4위, 7일간 **+1,085스타**)에 새로 올라온 **qybaihe/skyphone**은 안드로이드 스마트폰을 터미널에서 실시간 음성·텍스트로 조작할 수 있게 해 주는 **단일 바이너리 Rust CLI**다([Upstar Trending AI Agents, 12/24](https://upstar.dev/t/ai-agents), [GitHub](https://github.com/qybaihe/skyphone)).

## 어떻게 동작하나
- **스크린샷 폴링 대신 WebRTC 실시간 스트리밍:** 기존 모바일 자동화 에이전트들은 ADB로 스크린샷을 한 장씩 찍어 비전 모델에 보내고 탭 좌표를 받는 느린 루프를 돌렸다. `skyphone`은 안드로이드 화면을 **WebRTC로 실시간 스트리밍**해 **ChatGPT의 Skydive 실시간 컴퓨터 유즈 엔진**에 연결함으로써 지연 시간을 크게 줄였다.
- **Rust 단일 바이너리:** 무거운 Python 환경이나 별도 데스크톱 GUI 앱을 깔 필요 없이 단일 Rust 실행 파일 하나로 동작해, 로컬 개발 환경이나 다른 CLI 에이전트 워크플로에 붙이기 가볍다.

## 맥락 — 데스크톱에서 스마트폰으로 번지는 컴퓨터 유즈
- 이번 주 GitHub AI 에이전트 주간 랭킹을 보면 1위 **NVIDIA NOCA**(+12,182★, 격리 머신 데스크톱·브라우저 에이전트), 2위 **Skyfall**(+2,621★, macOS 로컬 에이전트), 4위 **skyphone**(+1,085★, 안드로이드 WebRTC 에이전트)까지 상위권 대부분이 **컴퓨터·디바이스 유즈(Computer Use)** 도구로 채워졌다.
- 다만 모바일 화면을 클라우드 실시간 엔진으로 스트리밍하는 구조인 만큼, 금융 앱·인증 코드·메신저 등 민감한 화면이 노출되지 않도록 테스트용 보조 기기나 엄격한 사용 범위 통제가 전제돼야 한다.
