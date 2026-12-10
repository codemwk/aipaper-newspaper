---
title: "AI 모델: 구글 Gemini Transcribe 1·Live 1 — 8시간 녹음을 한 번에, 단어별 타임스탬프, 전문용어 1,000개 사전 등록. 실시간 버전은 시끄러운 8kHz 전화 음성에 강하고 88개 언어"
date: 2026-12-11T07:25:00+09:00
category: "AI 모델"
slug: "gemini-transcribe-1"
summary: "구글이 12/10 음성 인식 모델 두 종을 냈다. Gemini Transcribe 1은 최대 8시간 녹음을 한 요청으로 처리하고 단어 단위 타임스탬프, 15분 미만 녹음에서 화자 최대 8명 분리, 93개 언어를 지원하며 이전 모델보다 약 30% 빠르다. Gemini Transcribe Live 1은 음성 에이전트·전화 상담용 실시간 스트리밍 모델로 88개 언어, 8kHz 전화 음질과 짧은 대답·영숫자 인식을 강화했다. 둘 다 전문용어 최대 1,000개를 넣어 철자를 맞춘다. Artificial Analysis 기준 비스트리밍 WER 2.6%→2.2%. Gemini API·AI Studio에서 바로 쓸 수 있고, Gemini 앱과 유튜브 자동 자막에도 적용된다."
---

## 한줄 요약
회의·팟캐스트·실적 발표처럼 **긴 녹음**과, 음성 에이전트처럼 **시끄러운 실시간 대화** — 받아쓰기의 두 용도를 모델 두 개로 나눴다([Google 블로그](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-transcribe-1/)).

## 두 모델
| | Gemini Transcribe 1 (녹음 파일) | Gemini Transcribe Live 1 (실시간) |
|---|---|---|
| 용도 | 회의·팟캐스트·실적 발표 | 음성 에이전트·전화 상담 |
| 길이 | **최대 8시간** 한 요청 | 스트리밍 |
| 언어 | 93개 | 88개 |
| 특기 | 단어별 타임스탬프, 화자 8명 분리(15분 미만), 이전보다 약 30% 빠름 | 8kHz 전화 음질, 짧고 시끄러운 대답, 계좌번호 같은 영숫자 |
| 공통 | 전문용어 최대 **1,000개** 사전(약품명·티커·법률 인용) | ← |

## 성적 (구글 발표)
- Artificial Analysis: Transcribe 1 비스트리밍 WER **2.2%**(이전 2.6%), Live 1 스트리밍 WER 2.6%(전체 3위).
- Voice Arena: Live 1이 스트리밍 WER·고유명사 정확도 1위, 녹음 파일 부문 3위.
- FLEURS 25개 주요 언어 중 19개에서 WER/CER 5% 미만. 말한 언어를 자동 태깅해 돌려준다.

## 어디서 쓰나
- 개발자: Gemini API·Google AI Studio에서 오늘부터. 기업: Gemini for business에서 정식.
- 소비자: Gemini 앱, **유튜브 모든 영상(쇼츠 포함) 자동 자막**, Chrome·Antigravity에 순차 적용. Pipecat·Agora·LiveKit·Stream이 Live 1을 연동 중.
- 가격은 발표문에 나오지 않았다.

## 왜 중요한가
- 사전 등록 1,000개는 실용적이다. 종목 티커·인물명·업계 용어를 넣으면 **시황 방송·실적 발표 받아쓰기**에서 가장 흔한 오류(고유명사 철자)를 줄인다.
- 8시간 + 단어별 타임스탬프는 긴 영상 자막·하이라이트 클립 자동화의 기본 재료다. 12/9호의 Cohere Transcribe 2(내려받아 로컬 실행)와 **클라우드 vs 로컬** 선택지가 같은 주에 나란히 생겼다.

## 출처
- [Google — Gemini Transcribe Live 1 and Gemini Transcribe 1 (12/10)](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-transcribe-1/)
