---
title: "AI 모델: ‘한 글자씩’이 아니라 ‘한 덩어리씩’ 쓰는 언어 모델 둘 — FLUX 만든 BFL의 첫 언어 모델 FLUNG 8B, 스위스 바젤대의 Basil 1B. 빠르지만 아직은 ‘개념 증명’"
date: 2026-12-11T07:30:00+09:00
category: "AI 모델"
slug: "diffusion-lm-flung-basil"
summary: "이미지 생성처럼 노이즈에서 문장을 ‘다듬어’ 만드는 확산(diffusion)·플로우 방식 언어 모델이 같은 주에 둘 나왔다. Black Forest Labs의 FLUNG 8B는 약 1조 토큰으로 처음부터 학습한 언어 플로우 모델로, 128토큰 블록을 한꺼번에 다듬어 한 번의 연산에 2~6.5토큰을 낸다. 사후학습 후 지식 테스트 오답률이 97%→34%로, 모르는 것엔 답을 삼가게 됐다. 가중치는 비상업(CC BY-NC 4.0). 바젤대 Basil 1B는 비교 모델보다 최소 22배 적은 890억 토큰으로 학습해 수학·코딩에서 구글·메타·알리바바의 소형 모델과 비슷하고, H200 한 장에서 초당 1,185토큰을 냈다."
---

## 한줄 요약
ChatGPT류 모델은 왼쪽에서 오른쪽으로 **토큰 하나에 연산 한 번**. 확산 언어 모델은 문단 여러 자리를 **동시에** 채우고 앞부분도 고쳐 쓴다. 속도의 대안이 연구실에서 공개 가중치로 나오고 있다.

## FLUNG 8B — Black Forest Labs
- **무엇:** FLUX(이미지)의 원리를 텍스트에 옮긴 첫 언어 모델. 이름은 FLUx + laNGuage. 오픈 데이터 약 1조 토큰으로 **자기회귀 모델 초기화 없이** 처음부터 학습([BFL 연구 페이지](https://bfl.ai/research/flung)).
- **속도:** 128토큰 블록 단위. 블록당 64스텝에서 연산 1회에 약 2토큰, 32스텝에서 약 4토큰, 조기 종료를 켜면 4.8~6.5토큰. 교사 모델 대비 연산 횟수를 최대 13배 줄였다.
- **품질:** 같은 크기 공개 확산 모델들과 수학·코드·지시 이행에서 비슷하거나 앞서지만, 훨씬 큰 예산으로 학습한 자기회귀 모델(OLMo 3 7B)에는 대부분 벤치마크에서 **확실히 뒤진다**(BFL 스스로 명시).
- **정직성:** 강화학습 후 지식 테스트 오답률 97%→34%. 가상의 인물·사물에 대해 지어내던 비율이 매번 → 10번에 1번으로([The Decoder](https://the-decoder.com/black-forest-labs-releases-flung-8b-its-first-language-model-built-with-its-flux-image-generation-technique/)).
- **공개:** Hugging Face, **CC BY-NC 4.0(비상업)**, GPU 한 장, 주로 영어·코드. 연구용 개념 증명.

## Basil 1B — 스위스 바젤대
- 스위스 최초의 추론형 확산 언어 모델. **890억 토큰** — 비교 모델보다 최소 22배 적은 데이터.
- 수학·코딩 초기 테스트에서 구글·메타·알리바바의 같은 급 소형 모델과 비슷, 더 큰 확산 모델 2종보다 수학을 더 풀었다.
- **H200 한 장에서 초당 1,185토큰**, 팀이 테스트한 확산 모델 중 가장 빠름. 공개 완료, 다음은 성능 확대와 산업 적용([바젤대 발표](https://www.unibas.ch/en/News-Events/News/Uni-Research/Basil-1B-Basel-AI-Model-for-Math-Code-Diffusion-Reasoning-data-efficient.html)).

## 왜 중요한가
- 에이전트는 짧은 답을 **수천 번** 부른다. 품질이 조금 낮아도 몇 배 빠르고 싼 모델이 맞는 자리(분류·추출·초안·코드 자동완성)가 있다. 확산 언어 모델은 그 자리를 노린다.
- 이미지 모델 회사가 언어로 넘어온 것도 신호다. 같은 플로우 방식이면 텍스트·이미지·영상을 **한 구조로** 다루는 모델로 이어질 수 있다. 다만 지금 실전 투입감은 아니다 — 비상업 라이선스이고, 같은 크기 자기회귀 모델에 아직 뒤진다.

## 출처
- [Black Forest Labs — FLUNG: Towards Training Your Language Flow Model from Scratch](https://bfl.ai/research/flung)
- [The Decoder — BFL releases Flung 8B (12/10)](https://the-decoder.com/black-forest-labs-releases-flung-8b-its-first-language-model-built-with-its-flux-image-generation-technique/)
- [Hugging Face — black-forest-labs/flung-8b](https://huggingface.co/black-forest-labs/flung-8b)
- [University of Basel — Basil 1B (12/10)](https://www.unibas.ch/en/News-Events/News/Uni-Research/Basil-1B-Basel-AI-Model-for-Math-Code-Diffusion-Reasoning-data-efficient.html)
