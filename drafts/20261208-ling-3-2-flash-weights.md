---
title: "AI 모델: 앤트그룹 Ling-3.2-flash, 가중치까지 MIT로 풀었다 — 560B(활성 25B)·100만 토큰·텍스트·이미지·영상 입력. 단 파일만 575GB"
date: 2026-12-08T07:10:00+09:00
category: "AI 모델"
slug: "ling-3-2-flash-weights"
summary: "11/10 본지가 ‘가중치 공개 여부 미확인’으로 남겼던 앤트그룹(inclusionAI) Ling-3.2-flash가 12/7 허깅페이스·ModelScope에 MIT 라이선스로 올라왔다. 총 560B 중 토큰당 25B를 쓰는 MoE, 컨텍스트 100만 토큰, 텍스트·이미지·영상 입력. vLLM·SGLang 첫날 지원. 회사 발표 기준 자체 코드베이스 평가 DeepSWE 59.7%→72.1%, 문서 추출 OmniDocBench 1.5 92.1. 파일은 약 575GB로 개인 PC용은 아니다."
---

## 한줄 요약
11/5 API로 먼저 나온 Ling-3.2-flash가 **12/7 가중치를 MIT 라이선스로** 공개했다. 상업 이용 제한이 거의 없는 라이선스라 기업이 자체 서버에 올리기 쉽다([허깅페이스 inclusionAI/Ling-3.2-flash](https://huggingface.co/inclusionAI/Ling-3.2-flash)).

## 사양
- **구조:** MoE, 총 560B·토큰당 활성 25B, 컨텍스트 1M 토큰, 입력 텍스트·이미지·영상 → 출력 텍스트.
- **실행:** vLLM·SGLang 첫날 지원. 파일 약 575GB — 멀티 GPU 서버급이다([Pasquale Pillitteri, 12/7](https://pasqualepillitteri.it/en/news/40476/ant-group-releases-ling-3-2-flash-weights)).
- **이름 주의:** 여러 회사에서 ‘Flash’는 경량판이지만 여기선 **큰 형**이다. 11월 말 나온 Ling-3.2-air(124B)가 작은 쪽.

## 회사가 밝힌 성능 (자체 수치)
- DeepSWE(기존 코드베이스에서 여러 단계 엔지니어링 작업, 앤트 자체 평가): 59.7% → **72.1%**.
- 문서에서 글·표·수식 추출 OmniDocBench 1.5: **92.1**.
- GDP.pdf 전체 통과율 12.6% → 24.8%, Terminal-Bench-Science 0.1 통과율 전작 대비 4배+([AI Tracker, 12/7](https://ai-tracker.rootstudio.io/news/2026-12-07-ling-3-2-flash-open-weights)).
- 모두 회사 발표 수치이며 독립 검증 전이다.

## 왜 중요한가
- 같은 주 Qwen4-35B-A3B(Apache-2.0)가 ‘24GB GPU 한 장’ 쪽이라면, Ling-3.2-flash는 **‘사내 서버에 올리는 대형 멀티모달’** 쪽의 오픈 선택지다. 특히 문서 추출 점수가 높아 **PDF·스캔 문서를 위키로 정리하는 파이프라인**(세컨드 브레인, 사내 지식베이스)에 후보가 된다.
- 개인 사용자에겐 직접 돌리기보다 이 가중치를 올린 **저가 API 공급사**가 생기는지를 지켜보는 게 현실적이다.

## 출처
- [Hugging Face — inclusionAI/Ling-3.2-flash (12/7 생성, MIT)](https://huggingface.co/inclusionAI/Ling-3.2-flash)
- [AI Tracker (12/7)](https://ai-tracker.rootstudio.io/news/2026-12-07-ling-3-2-flash-open-weights)
- [Pasquale Pillitteri (12/7)](https://pasqualepillitteri.it/en/news/40476/ant-group-releases-ling-3-2-flash-weights)
