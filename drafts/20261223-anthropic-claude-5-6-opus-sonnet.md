---
title: "AI 모델: Anthropic ‘Claude Opus 5.6 · Sonnet 5.6’ 동시 출시 — 가격은 그대로, 3D·공간 인식 강화와 생물학·암호학 차단 안전장치"
date: 2026-12-23T06:46:00+09:00
category: "AI 모델"
slug: "anthropic-claude-5-6-opus-sonnet"
summary: "Anthropic이 12월 21일 Claude Opus 5.6과 Sonnet 5.6을 공개했다. API 가격은 이전 세대와 동일하게 Opus 4/20달러, Sonnet 2/10달러(100만 토큰당 입력/출력)로 동결했고, Sonnet 5.6은 claude.ai 무료 플랜 기본 모델이 됐다. 장기 에이전트 코딩과 시각·공간 인식이 크게 올라 ‘Claude 3D Builds’ 아티팩트를 지원하며, 반대로 생물학(CB-2)·사이버보안·암호학·LLM 사전학습 영역은 강력한 차단·우회 안전장치를 걸었다."
---

## 한줄 요약
Anthropic이 12월 21일 플래그십 **Claude Opus 5.6**과 주력 모델 **Claude Sonnet 5.6**을 동시 출시했다([Anthropic 공식 발표, 12/21](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6)). 토큰 단가는 동결하면서 코딩·시각·3D 능력을 끌어올렸고, 무료 사용자 기본 모델도 Sonnet 5.6으로 격상했다.

## 달라진 핵심 포인트
- **가격 동결 + 연말 한도 2배:** API 단가는 Opus 5.6 **입력 4달러 / 출력 20달러**, Sonnet 5.6 **입력 2달러 / 출력 10달러**(100만 토큰 기준)로 기존 5.5 세대와 같다. 유료 플랜 사용자는 12월 21일부터 내년 1월 3일까지 사용량 한도가 최대 2배로 늘어난다.
- **시각·공간 인식과 3D:** Opus 5.6은 출처를 더 깊게 읽고 스스로 검산하는 성향이 강해졌으며, 특히 시각·공간 이해력이 크게 향상됐다. 프런트엔드 웹 작업, 밀도 높은 차트·문서 판독, 시뮬레이션 제작에 더해 새 아티팩트 기능 **‘Claude 3D Builds’**로 지시만으로 3D 모델을 만들고 다듬을 수 있다.
- **코딩 벤치마크:** Anthropic 공개 기준 에이전트 코딩(FrontierCode 2.0 Main)에서 Opus 5.6은 **57.6%**, Sonnet 5.6은 **52.1%**를 기록해 GPT-6.3 Astra(44.1%)와 Gemini 4 Neon(46.2%)을 앞섰다. Terminal-Bench 4.1에서도 Opus 5.6 **73.0%**, Sonnet 5.6 **67.9%**다.

## 눈여겨볼 대목: ‘보수적 차단’ 안전장치
- Opus 5.6은 생물학 무기 위험 기준선(CB-2)을 넘나드는 수준에 도달해, 안전장치를 보강하느라 일반 출시가 지연됐다([The New Stack, 12/21](https://thenewstack.io/anthropic-opus-sonnet-5-6/)).
- 적용 범위는 **생물학, 사이버보안, 암호학, 그리고 LLM 사전학습(pretraining) 연구**다. 일상적인 코딩이나 일반 머신러닝은 해당하지 않지만, 경계선에 걸리는 요청은 이전 세대 모델로 자동 우회(redirect)된다.
- Anthropic은 “오탐(false positive)으로 일부 정당한 연구가 막힐 수 있음을 알지만, 처음엔 엄격하게 시작해 점차 좁혀가겠다”고 명시했다. 모델 성능이 임계점을 넘을수록 ‘성능 향상’과 ‘사용 영역 제한’이 함께 오는 시대가 본격화되고 있다.
