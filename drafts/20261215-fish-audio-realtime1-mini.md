---
title: "AI 콘텐츠: Fish Audio ‘Realtime1-Mini’ 공개 — 활성 3B짜리 오픈 웨이트 음성 에이전트가 전화 상담 벤치마크 1위. 말 끊기·맞장구를 0.32초마다 판단하는 ‘턴 감지’ 모델도 따로 풀었다"
date: 2026-12-15T07:00:00+09:00
category: "AI 콘텐츠"
slug: "fish-audio-realtime1-mini"
summary: "TTS로 알려진 Fish Audio가 12/14 실시간 음성 에이전트의 핵심 ‘Realtime1-Mini’를 오픈 웨이트로 공개했다. 35B 중 3B만 쓰는 MoE 오디오 추론 모델(Thinker)이 받아쓰기 없이 음성을 바로 듣고 생각한 뒤 답하거나 도구를 부르고, 별도 턴 감지 모델(ATD)이 320ms마다 ‘지금 말할지·기다릴지·멈출지’를 정한다. 회사 발표로 Artificial Analysis 음성-대-음성 지수 84.9(23개 중 5위), τ-Voice 2.0 80.7로 비교 대상 중 1위(통신 상담 95.3). 첫 토큰 77–85ms. 라이선스는 연매출 50만 달러 미만이면 상업 사용 무료인 자체 커뮤니티 라이선스."
---

## 한줄 요약
음성 AI의 진짜 난제는 목소리가 아니라 **“언제 말하고 언제 입을 다무느냐”**다. Fish Audio가 그 부분까지 통째로 공개했다([Fish Audio 블로그, 12/14](https://fish.audio/blog/fish-audio-realtime1-mini/)).

- 지난번 저장하신 Fish Audio Drama 3(감정 연기 TTS)와 이어지는 소식입니다. 이번엔 ‘읽어 주는 목소리’가 아니라 ‘대화하는 에이전트’ 쪽입니다.

## 구조: 세 부품
1. **Thinker(35B-A3B):** 발신자 음성을 실시간으로 받아 **텍스트 변환 없이** 바로 이해하고, 생각한 뒤 ‘말할 문장’이나 ‘도구 호출’을 낸다. Qwen3.5-35B-A3B 기반.
2. **ATD(턴 감지):** 사용자 음성 + ‘지금 AI가 말하는 중인지’ 신호만 보고 320ms마다 판단 — 미리 답 준비, 말하기, 맞장구(“네네”)엔 계속 말하기, 진짜 끼어들면 양보. 별도 VAD 없이 동작하며 **단독 모듈**로도 공개돼 기존 STT+LLM+TTS 파이프라인에 끼울 수 있다.
3. **목소리:** 직접 설치 시엔 스트리밍 TTS(S3 Pro·S2 등)와 붙이고, 회사 호스팅 API는 전이중 모델 Live 3를 쓴다.

## 숫자(회사 발표)
| 항목 | 값 |
|---|---|
| AA Speech-to-Speech v2.1 지수 | 84.9 (23개 중 5위; Gemini 4 Live High 86.6, Grok Voice 3.0 85.5) |
| τ-Voice 2.0(상담 과제) | 80.7, 비교 대상 1위 — 통신 분야 95.3 |
| Big Bench Audio | 99.7, 비교 대상 1위 |
| 약점 | 열린 대화 속 도구 호출 완료율(Arena 과제 성공 82.6) |
| 턴 감지 정확도 | 영어 실제 대화 92.5%(F1), 10개 언어 85.3–92.8% |
| 지연 | 첫 토큰 77–85ms; H200 1장으로 턴 감지 640세션 동시 처리 |
- 벤치마크 수치는 회사가 자사 프로덕션 엔드포인트로 낸 것이다. 10개 언어에 **한국어가 포함되는지는 공개 자료에서 확인되지 않았다**(모델 카드 언어 표기는 영어·중국어).

## 라이선스와 비용
- **Fish Audio Community License 1.1:** 연구·비상업 무료, **연매출 50만 달러 미만이면 상업 사용도 무료**. 호스팅 서비스나 그 이상 매출은 별도 계약.
- 직접 돌리려면 데이터센터 GPU급(H200 한 장에 Thinker·ATD·TTS를 올리는 예시가 SGLang 문서에 있다). 개인은 호스팅 API로 체험하는 편이 현실적.

## 왜 중요한가
- 전화 예약·상담 같은 음성 에이전트를 만들 때 지금까지는 **폐쇄형 실시간 API**(Gemini Live, GPT 실시간 모델 등)가 사실상 유일한 고품질 선택지였다. 상위권 근처 성능의 오픈 웨이트가 나오면서 **비용·데이터 보관 위치를 직접 정하는** 길이 열렸다.
- 턴 감지 모델을 따로 푼 것이 실속 있다. 음성 봇이 “말 끊고 들어오는” 문제는 대개 모델이 아니라 이 타이밍 판단에서 생긴다.

## 출처
- [Fish Audio — Open-Sources Realtime1-Mini (12/14)](https://fish.audio/blog/fish-audio-realtime1-mini/)
- [Hugging Face — fishaudio/realtime1-mini-thinker (라이선스)](https://huggingface.co/fishaudio/realtime1-mini-thinker)
- [GitHub — fishaudio/fish-realtime](https://github.com/fishaudio/fish-realtime)
