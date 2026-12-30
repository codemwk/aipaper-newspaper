---
title: "AI 모델: InclusionAI LLaDA3.0-Air-Preview — 별도 초안 모델 없이 직접 초안을 쓰고 검증하는 공개 모델"
date: 2026-12-31T07:11:47+09:00
category: "AI 모델"
slug: "inclusionai-llada30-air-self-speculative"
summary: "Ant Group의 InclusionAI가 MIT 라이선스로 비전·언어 모델 LLaDA3.0-Air-Preview를 공개했다. 한 모델이 여러 토큰의 초안을 동시에 만들고 스스로 검증한다."
---

## 한줄 요약
Ant Group의 **InclusionAI**가 Hugging Face에 **LLaDA3.0-Air-Preview**를 공개했다. 저장소는 12월 30일 17시 16분(KST)에 생성됐다. 이미지와 글을 이해하는 모델로 MIT 라이선스이며, 모델 카드에 중국어와 영어가 지원 언어로 표시돼 있다([Hugging Face](https://huggingface.co/inclusionAI/LLaDA3.0-Air-Preview)).

## 주요 내용
- **기반 모델:** 전체 1,240억 개, 활성 55억 개 매개변수를 가진 Ling-3.2-Air를 추가로 학습했다.
- **자체 검증 디코딩:** 확산 방식으로 여러 토큰의 초안을 병렬로 만든 뒤 같은 모델이 이를 검증한다. 일반적인 추측 디코딩처럼 별도의 작은 초안 모델을 함께 띄울 필요가 없다.
- **속도:** 개발팀 측정에서 같은 모델의 일반 순차 생성과 비교해 전체 처리 속도가 일반 작업 3.27배, 에이전트 단계당 2.44배, 비전·언어 작업 2.58배였다. 에이전트 작업의 전체 시간에는 도구 실행 시간도 영향을 준다([기술 문서](https://www.inclusion-ai.org/LLaDA3.0/)).

## 의미
언어 모델은 보통 토큰을 하나씩 만들기 때문에 긴 답이나 여러 단계를 거치는 에이전트 작업에서 시간이 걸린다. 이 모델은 **가속을 위해 모델 두 개를 관리해야 하는 부담**을 줄이려 한다. 이름대로 프리뷰 버전이고, 전체 매개변수가 1,000억 개를 넘어 개인용 맥에서 바로 돌리기에는 크다.
