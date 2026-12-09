---
title: "GitHub 트렌드: magnitude — ‘메모리보다 큰 모델’을 맥 미니에서. 모델 조각을 GPU·RAM·SSD에 나눠 두고 필요한 것만 미리 끌어온다. 552B DeepSeek도 돌아가지만 초당 6~13토큰"
date: 2026-12-10T07:15:00+09:00
category: "GitHub 트렌드"
slug: "github-magnitude-ssd-moe"
summary: "오픈소스 추론 엔진 magnitudedev/magnitude가 GitHub 일간 트렌딩 1위(하루 +1,585, 12/10 아침 기준)에 올랐다. 주간 +3,172, 누적 약 1.47만 스타, Apache-2.0. 요즘 큰 오픈 모델 대부분이 토큰마다 전문가(expert) 약 5%만 쓰는 MoE라는 점을 이용해, 자주 쓰는 조각은 GPU·RAM에, 나머지는 SSD에 두고 다음에 필요할 조각을 미리 올린다. 칩별 커널 자동 튜닝·추측 디코딩 드래프터 자동 짝짓기, Codex·OpenCode 등 에이전트에 원클릭 연결. 공식 벤치(12/7)에서 맥 미니 M4 Pro 48GB는 Qwen 4 35B-A3B 초당 96토큰, 180B Qwen 3.8 Flash Next 53토큰, 552B DeepSeek V4.1 Flash(2비트 249GB) 6토큰."
---

## 한줄 요약
“내 컴퓨터 메모리가 48GB인데 249GB짜리 모델을 돌린다”가 magnitude의 약속이다. 비결은 모델 전체를 메모리에 올리지 않는 것 — **지금 필요한 조각만 제때 꺼내 쓴다**([GitHub — magnitudedev/magnitude](https://github.com/magnitudedev/magnitude)).

## 어떻게 가능한가 (코드 없이)
- 요즘 큰 오픈 모델은 대부분 **MoE(전문가 혼합)**다. 수백 개 ‘전문가’ 조각 중 토큰마다 약 5%만 깨어난다.
- magnitude는 모델을 3층으로 나눈다: **GPU 메모리**엔 공용 층과 가장 자주 쓰는 전문가, **시스템 RAM**엔 그다음, **NVMe SSD**엔 나머지. 토큰마다 다음에 필요할 전문가를 **예측해 SSD → RAM → GPU로 미리 올린다.**
- 내려받을 때 **내 칩에 맞춰 커널을 자동 튜닝**하고, 모델마다 가장 잘 맞는 추측 디코딩용 작은 ‘드래프터’를 짝지어 준다. 플래그·수동 설정 없음.
- 여러 에이전트가 동시에 붙는 상황을 가정해 KV 메모리를 유연하게 쓰고 공통 프롬프트 캐시를 공유한다. **Pi·OpenCode·Hermes·Codex 등에 원클릭 연결.** 데스크톱 앱·CLI·Docker, 맥·윈도·리눅스.

## 맥 미니에서 실제 속도 (공식 벤치 v0.3.20, 12/7, 64K 컨텍스트)
| 모델 (전체/활성) | 디스크 | M2 Pro 32GB | M4 Pro 48GB | M5 Pro 48GB |
|---|---|---|---|---|
| Qwen 4 35B-A3B (NVFP4) | 44GB | 36 | 96 | 99 |
| Qwen 3.8 Flash Next 180B/6B (2비트) | 66GB | 24 | 53 | 56 |
| DeepSeek V4.1 Flash 552B/16B (2비트) | 249GB | 4 | 6 | 13 |
(디코딩 초당 토큰, [magnitude 벤치마크](https://magnitude.dev/benchmarks))

## 써보기 전에
- **‘돌아간다’와 ‘쓸 만하다’는 다르다.** 552B급은 2비트 양자화라 원본보다 품질이 떨어질 수 있고, 맥 미니에서 초당 6~13토큰이면 대화용으론 느리다. 현실적인 지점은 35B~180B급.
- 모델 크기만큼 **빈 디스크 공간**이 필요하고, 메모리를 넘치는 모델은 **SSD 속도가 곧 생성 속도**다.
- 12/9 하루에 CLI가 0.3.21→0.3.23까지 세 번 올라갔다. 0.3.21·0.3.22 데스크톱은 앱 내 업데이트가 실패하니 설치 파일을 새로 받아야 한다(README 공지).

## 왜 중요한가
- 로컬 AI의 병목은 그동안 ‘메모리 용량’이었다. MoE가 표준이 되면서 병목이 **‘SSD 대역폭과 예측 정확도’**로 바뀌고 있다 — 같은 주 트렌딩에 Strata(+8,036)·basalt(+1,879) 같은 로컬 추론 엔진이 줄줄이 오른 이유다.
- 상시 켜둔 맥 미니에서 토큰 비용 없이 **에이전트 하위 작업(요약·분류·코드 검토)**을 돌리는 구성이 한층 현실적이 됐다. 클라우드 서브에이전트(오늘 Ember 1.1 기사)와 비용을 비교해볼 만하다.

## 출처
- [GitHub — magnitudedev/magnitude](https://github.com/magnitudedev/magnitude)
- [magnitude 벤치마크 (v0.3.20, 12/7)](https://magnitude.dev/benchmarks)
- [GitHub Trending — 일간·주간 (12/10 07시 KST 확인)](https://github.com/trending?since=weekly)
