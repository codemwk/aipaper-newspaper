---
title: "구글 Gemini Helium 출시 — 출력 토큰 40% 줄이고 코딩 턴 2배 빨라진 고속·병렬 서브에이전트용 모델. 입력 $1.50·출력 $7.50, 개발자 편집 취소율 40% 감소"
date: 2026-12-19T07:00:00+09:00
category: "AI 모델"
slug: "gemini-helium-fast-subagents"
summary: "구글 딥마인드가 12/18 고속·고효율 워크플로와 병렬 서브에이전트 실행에 특화된 신규 모델 Gemini Helium을 공개했다. 기본 사고 설정에서 기존 Gemini Hydrogen의 최고 지능 점수와 동급 성능을 내면서 출력 토큰을 40% 이상 줄였고, 라이브 코딩 비용을 20~30% 절감하며 xhigh 설정에서 코딩 턴 속도를 최대 2배 끌어올렸다. 가격 입력 $1.50·출력 $7.50(100만 토큰당), 100만 토큰 컨텍스트. 기존 코드베이스 수정 시 불필요한 작업과 근거 없는 주장을 절반 가까이 줄여 개발자 편집 취소·되돌림이 40%, 반복 파일 읽기가 54% 감소했다."
---

## 한줄 요약
구글 딥마인드가 “가장 큰 모델 하나” 대신 **빠르고 말을 덜 낭비하는 실무·서브에이전트용 모델** **Gemini Helium**을 12월 18일 출시했다([Google Blog, 12/18](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/)).

## 무엇이 달라졌나
- **토큰 절약과 속도:** 기본 사고(default thinking) 설정에서 기존 Gemini Hydrogen의 최고 지능 수준을 유지하면서도 **출력 토큰을 40% 이상** 덜 쓴다. 구글 내부 라이브 코딩 테스트에서는 중간(medium) 사고 기준 추정 비용이 **20~30% 낮아졌고**, 최고(xhigh) 사고 기준 코딩 턴 완료 속도가 **최대 2배** 빨라졌다.
- **절제된 코드 편집(Disciplined execution):** 에이전트 코딩에서 가장 성가신 문제는 요청하지 않은 주변 코드까지 건드려 되돌리게 만드는 것이다. 구글 내부 평가에서 Helium은 Hydrogen 대비 **요청하지 않은 작업(unrequested actions)을 절반 이상**, **근거 없는 주장(fabricated claims)을 거의 절반** 줄였다. 그 결과 라이브 코딩에서 **반복 파일 읽기 54% 감소**, **개발자 편집 취소·되돌림 40% 감소**를 기록했다.
- **워크플로·웹 개발 지표:** Zapier의 개편된 다단계 업무 벤치마크 **AutomationBench v1.5에서 52.0%**를 기록해 일부 대형 프런티어 모델을 앞섰다. Code Arena: WebDev 리더보드에서는 Hydrogen 대비 56점 오른 **1,755점**으로 상위 10위권 중 가장 빠른 모델이 됐고, Artificial Analysis Intelligence Index v5.1(xhigh)은 55점(Hydrogen 50점)을 기록했다.

## 가격과 제공처
- **API 가격:** 입력 **100만 토큰당 $1.50**, 출력 **100만 토큰당 $7.50**, **100만 토큰 컨텍스트** 지원.
- **이용 경로:** Gemini API, Google AI Studio, Google Antigravity, Gemini for Business, Gemini 앱, Google AI Pro·Ultra 구독자의 Google Search AI Mode에 12월 18일부터 순차 적용된다.

## 왜 중요한가
최근 에이전트 아키텍처는 대형 모델이 전체 계획을 세우고(예: Gemini Neon), 파일 탐색·리서치·부분 수정 같은 **고빈도 병렬 작업은 빠르고 규율 있는 서브에이전트에 맡기는 2단 구조**로 굳어지고 있다. Helium은 단순히 “싼 경량 모델”이 아니라, 반복 파일 읽기와 과잉 편집을 억제해 **실제 에이전트 루프의 총비용과 체감 대기시간을 낮추는 데 초점**을 맞춘 모델이다.
