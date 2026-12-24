---
title: "GitHub 트렌드: Runway, 34개 AI 영상·이미지·오디오·3D 모델을 터미널 한 줄로 돌리는 ‘Runway CLI’ 오픈소스(Apache 2.0) 공개"
date: 2026-12-25T06:51:00+09:00
category: "GitHub 트렌드"
slug: "runway-cli-open-source-terminal-media"
summary: "Runway가 12월 23~24일 Apache 2.0 라이선스로 오픈소스 ‘Runway CLI’를 공개했다. Homebrew·npm·단일 바이너리로 설치해 SDK 보일러플레이트나 폴링 루프 없이 터미널 한 줄로 영상·이미지·오디오·3D 에셋을 생성·다운로드할 수 있다. Runway Dev API에 올라온 34개 영상 모델(Google·xAI·ByteDance·Kling·Meta·Alibaba·MiniMax 등 서드파티 포함)과 초당 실시간 크레딧 단가까지 CLI에서 바로 조회한다."
---

## 한줄 요약
**Runway**가 자사 API와 서드파티 미디어 생성 모델을 터미널에서 한 줄 명령으로 실행하는 오픈소스 도구 **Runway CLI**(Apache 2.0)를 공개했다([i10X News, 12/24](https://i10x.ai/news/runway-cli-terminal-ai-video-models-api-pricing-fal), [designtools.fyi, 12/23](https://designtools.fyi/news)). 웹 UI를 열거나 SDK 폴링 코드를 짜지 않고도 셸 파이프·CI 스크립트·코딩 에이전트에서 곧바로 미디어 에셋을 뽑아 쓸 수 있다.

## 실무에서 바로 체감되는 3가지 설계
- **설치와 실행의 단순화:** macOS·Linux용 Homebrew(`brew install runwayml/tap/runway`), Node.js 20+용 npm(`npm install -g @runwayml/cli`), 체크섬 검증된 독립 바이너리 3가지를 모두 제공한다. `runway auth login`으로 API 키만 등록하면 로컬 파일 업로드→작업 폴링→결과물 다운로드까지 단일 명령으로 처리한다.
- **34개 멀티 벤더 모델 + 라이브 스키마:** 자사 모델뿐 아니라 Runway Dev API에 연동된 **Google, xAI, ByteDance, Kling, Meta, Alibaba, MiniMax 등 34개 AI 영상 모델**과 이미지·오디오·3D 도구를 출시 당일 바로 호출할 수 있다. 파라미터 스키마를 하드코딩하지 않고 라이브로 받아오는 구조다.
- **터미널 안의 실시간 단가 비교:** 각 모델의 **초당 실시간 크레딧 단가**를 터미널에서 바로 조회할 수 있는데, 같은 인터페이스 안에서 모델 간 단가 격차가 최대 **75배**에 달한다. 에이전트나 자동화 스크립트가 작업 예산에 맞춰 모델을 고르기 쉬워졌다.

## 왜 중요한가
- Claude Code나 Codex처럼 터미널을 주 무대로 삼는 에이전트가 늘어나면서, **크리에이티브 도구 역시 웹 대시보드보다 CLI와 MCP 인터페이스를 먼저 내놓는 흐름**이 뚜렷하다. 영상·오디오 생성을 빌드 파이프라인의 한 단계로 편입하려는 개발자·크리에이티브 테크놀로지스트에게 당장 쓸 만한 도구다.
