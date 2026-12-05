---
title: "AI 모델: 인도 Soket AI의 EKA-1 오픈 웨이트 — 26B 중 토큰당 3.6B만 쓰는 Mamba-2·MoE 하이브리드. 6만4천 토큰 생성까지 속도 저하 23%, 캐시는 0.26GiB"
date: 2026-12-06T07:15:00+09:00
category: "AI 모델"
slug: "soket-eka-1-open"
summary: "인도 정부 IndiaAI Mission이 주도한 2,700만 달러 시드를 받은 벵갈루루의 Soket AI가 12/3 EKA-1 사후학습 체크포인트를 Hugging Face에 공개했다(Apache-2.0, 약관 동의 후 다운로드). 26.3B 파라미터 중 토큰당 3.6B만 활성, 52층 중 어텐션은 6층뿐이라 64K 토큰 시퀀스의 캐시·상태가 약 0.26GiB다. H100 한 장·동시 100요청에서 64K 생성 시 초당 3,087토큰으로 비교 모델 중 최고였다고 회사는 밝혔다. RL 전(SFT만) 버전이고 지시 따르기(IFEval)는 8개 중 꼴찌다."
---

## 한줄 요약
EKA-1은 “더 똑똑한 모델”보다 **“에이전트가 수만 토큰을 떠들어도 느려지지 않는 모델”**을 노렸다. 그리고 인도어 토크나이저를 처음부터 새로 짰다([Soket 블로그, 12/3](https://soket.ai/blogs/eka_1)).

## 구조: 어텐션을 거의 빼다
- 52층 = **Mamba-2 23층**(문맥이 길어져도 상태 크기 고정) + **Latent MoE 23층**(전문가 128개 중 6개 + 공유 1개) + **어텐션 6층**(전체의 11.5%, 압축 캐시를 쓰는 MLA).
- 결과: 64K 토큰 시퀀스의 캐시+상태가 약 **0.26GiB**. 문맥 창은 64K.

## 회사가 밝힌 숫자 (H100 1장, 동시 100요청)
- 생성 길이 1K→64K에서 토큰당 지연 증가 **23%**. 같은 구간 Sarvam-30B는 2.7배, GLM-4.7-Flash는 4.8배 느려졌다(vLLM).
- 64K 생성 시 처리량: EKA-1 **3,087 tok/s**, Nemotron-3-Nano 2,644, GPT-OSS-20B 2,271. 다만 15K 토큰 이하 짧은 프롬프트에선 GPT-OSS-20B가 더 빠르다.
- 벤치: HumanEval 95.1·HumanEval+ 89.6(비교 8개 중 1위), GSM8K 92.0·MATH-500 92.2(7위), **IFEval 72.6(8위)**. RL을 아직 안 한 SFT 체크포인트라 지시 따르기가 약하다고 스스로 밝혔다.
- 256K 어휘 토크나이저: 인도 10대 언어 문자당 0.335토큰으로 비교 토크나이저 중 최소.

## 공개 범위
- [Hugging Face soketlabs/EKA-1](https://huggingface.co/soketlabs/EKA-1): Apache-2.0, 약관 동의(gated) 후 다운로드. 토크나이저·평가 코드도 공개, **베이스 모델은 비공개**. RL·에이전트·안전성 결과는 추후.
- 학습: H100 896장, 약 79만 GPU시간(약 37일), 6.5조 토큰. 2,700만 달러 시드는 IndiaAI Mission 주도([The Week/PTI, 12/5](https://www.theweek.in/wire-updates/business/2026/12/05/india-ai-mission-backed-startup-soket-ai-raises-usd-27-million-seed-round-to-build-frontier-ai.html)).

## 왜 중요한가
- 에이전트 비용의 주범은 ‘긴 대화에서 점점 비싸지는 어텐션’이다. Mamba 계열 하이브리드가 **긴 세션 서빙비를 평평하게** 만든다는 증거가 하나 더 쌓였다(Nemotron-3-Nano도 비슷하게 평평).
- ‘국가 주도 오픈 모델’이 영어 우선 모델의 토크나이저 비효율을 정면으로 겨눈다. 한국어 모델에도 그대로 적용되는 논점이다 — 같은 문장을 더 적은 토큰으로 = 더 싸고 더 긴 문맥.
