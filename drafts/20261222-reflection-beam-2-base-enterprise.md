---
title: "Reflection AI, 839B MoE ‘Beam 2.0 Base’ 기업 전용 공개 — 직접 사후학습해 모델 가중치를 완전 소유하는 방식"
date: 2026-12-22T07:03:00+09:00
category: "AI 모델"
slug: "reflection-beam-2-base-enterprise"
summary: "토큰 효율이 높은 오픈 모델로 주목받은 뉴욕 스타트업 Reflection AI가 12월 21일 839B 파라미터(토큰당 39B 활성) 희소 MoE 사전학습 모델 ‘Beam 2.0 Base’를 공개했다. 기존 Beam 1.0과 달리 이번 베이스 모델은 Apache 2.0이 아니라 승인 기업 전용 프로그램(TAP)으로만 제공되지만, 기업이 자사 금융·제약 데이터로 사후학습한 파생 모델의 가중치 소유권은 Reflection이 일절 주장하지 않는다."
---

## 한줄 요약
Reflection AI가 12월 21일 **Beam 2.0 Base**를 공개했다. 핵심은 “잘 다듬어진 범용 챗봇”이 아니라, **기업이 자사 데이터로 직접 중간학습·사후학습(post-training)해 완전히 자기 소유 모델로 만들 수 있는 깨끗한 베이스 가중치**를 판다는 점이다([VentureBeat, 12/21](https://venturebeat.com/technology/reflection-ai-opens-access-to-beam-2-0-base-allowing-approved-enterprises-to-build-and-own-custom-post-trained-models)).

## Beam 2.0 Base의 기술적 변화
- **구조와 효율:** 총 **839B 파라미터** 규모의 희소 혼합 전문가(MoE) 모델이며, 토큰 하나를 처리할 때 **39B 파라미터**만 활성화한다.
- **학습·추론 속도:** Beam 1.0 Base 대비 사전학습 연산 효율이 **2배** 높아졌고, 다중 토큰 예측(multi-token prediction)을 적용해 강화학습(RL)과 추론 롤아웃 속도를 **30~50%** 끌어올렸다.
- **왜 ‘베이스 모델’을 따로 여나:** 이미 범용 지시 따르기에 맞춰 사후학습이 끝난 모델은 금융·제약 같은 전문 도메인 데이터를 깊게 녹여 넣기(midtraining)가 까다롭다. Reflection은 사후학습 전 단계의 베이스를 넘겨줘 기업 AI 팀이 자사 전용 모델을 빚도록 했다.

## 라이선스 전환과 보안 하네스 동시 출시
- **Apache 2.0은 내년 초로:** 정렬(alignment)이 안 된 사전학습 모델의 오남용 위험 때문에, 이번 Beam 2.0 Base는 **Trusted Access Program(TAP)** 심사를 통과한 기업에만 독점 라이선스로 열린다. 대신 사후학습을 마친 완성판 Beam 2.0은 내년 초 Apache 2.0 같은 허용적 라이선스로 풀 계획이다.
- **소유권 보장:** 승인 기업이 Beam 2.0 Base 위에 자사 데이터로 만든 파생 모델의 소유권은 **100% 고객사**에 귀속된다.
- **Laser Investigate:** 같은 날 Beam 1.0 기반의 온프레미스 멀티에이전트 사이버보안 사고 조사 하네스도 함께 내놓았다. Reflection은 최근 액센추어 연방서비스, 영국 국민보건서비스(NHS) 등을 포함해 수억 달러 규모 수주를 확보했다고 밝혔다.

## 실전 시사점
클라우드 API 임대 모델과 완전 오픈소스 사이에서, **“프론티어급 베이스를 라이선스로 받아 사내 데이터로 튜닝하고 가중치를 사내 자산으로 소유하는”** 제3의 엔터프라이즈 모델 공급 방식이 본격적으로 커지고 있다.
