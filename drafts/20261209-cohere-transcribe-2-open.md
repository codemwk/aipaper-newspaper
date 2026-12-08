---
title: "AI 콘텐츠: Cohere Transcribe 2 — 받아쓰기 AI를 무료로 내려받아 내 컴퓨터에서. 2B 모델은 한국어 오류율 2.28%, 4.5억짜리 Nano도 Whisper large-v3와 비슷. 단어별 타임스탬프·언어 자동 감지·‘깔끔 모드’ 추가, Apache 2.0"
date: 2026-12-09T07:45:00+09:00
category: "AI 콘텐츠"
slug: "cohere-transcribe-2-open"
summary: "Cohere가 12/7 음성 인식 모델 Transcribe 2(2B)와 Transcribe 2 Nano(450M)를 Apache 2.0 오픈 가중치로 냈다. 한국어 포함 14개 언어. Hugging Face Open ASR 리더보드 영어 평균 WER 4.39%로 오픈 모델 1위라고 밝혔고, FLEURS 한국어 CER은 2B 2.28%, Nano 2.67%(Whisper large-v3 2.69%, 이전 Cohere Transcribe 3.78%). 단어별 타임스탬프, 언어 자동 감지, 말 그대로(verbatim)/깔끔(clean) 모드가 새로 들어갔다. OpenRouter 가격은 초당 0.000025달러(2B)."
---

## 한줄 요약
회의 녹음·인터뷰·영상 자막용 받아쓰기를 **유료 API 없이 내 장비에서** 돌릴 선택지가 한 단계 좋아졌다. 한국어도 공식 지원 14개 언어에 들어 있다([Cohere 블로그, 12/7](https://cohere.com/blog/transcribe-2)).

## 무엇이 나왔나
- **두 모델:** Transcribe 2(20억 파라미터)와 Transcribe 2 Nano(4.5억, 노트북·폰·엣지용). 둘 다 Apache 2.0, Hugging Face에 공개.
- **새 기능:** 단어 단위 타임스탬프(자막 싱크·하이라이트 편집에 필수), 언어 자동 감지(켜도 오류율 변화 0.37%p 이내), **verbatim**(‘음, 어’까지 그대로)·**clean**(읽기 좋게 정리) 모드 선택.
- **지원 언어 14개:** 영어·프랑스어·독일어·이탈리아어·스페인어·포르투갈어·그리스어·네덜란드어·폴란드어·중국어·일본어·**한국어**·베트남어·아랍어.

## 숫자 (Cohere 측정)
- **영어:** Open ASR 리더보드 7개 데이터셋 평균 WER 4.39%(이전 모델 대비 1.87%p 개선), 오픈 모델 1위. Nano는 5.22%.
- **한국어(FLEURS, 글자 오류율 CER):** Transcribe 2 **2.28%**, Nano **2.67%**, Whisper large-v3 2.69%, 이전 Cohere Transcribe(3월) 3.78%([모델 카드](https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano)). 일본어는 2B 2.28%·Nano 4.17%.
- **시끄러운 환경:** 원거리 마이크 다화자 대화(CHiME-6) WER 13.26%로 ElevenLabs Scribe v3보다 38% 낮다고 주장.
- **속도:** 배치 처리 시 실시간의 8,700배 이상.
- **가격(관리형):** OpenRouter 초당 0.000025달러(2B), 0.00000833달러(Nano) — 1시간 녹음이면 각각 약 9센트, 3센트.

## 왜 중요한가
- 촬영·인터뷰 콘텐츠를 다루면 **자막·검색·하이라이트 편집**이 전부 받아쓰기에서 시작한다. 단어별 타임스탬프가 정확하면 “이 문장 나오는 구간만 잘라줘” 같은 편집 자동화가 가능해진다.
- 오픈 가중치라 **녹음 파일을 외부 서버에 올리지 않아도 된다** — 민감한 회의·출연자 음성을 다룰 때 중요한 차이.
- Superwhisper·Spokenly 같은 받아쓰기 앱이 이미 지원을 붙였다. Mac 사용자는 앱 설정에서 모델만 바꿔 시험해볼 수 있다. 단, 수치는 모두 Cohere 자체 측정이다.

## 출처
- [Cohere — Introducing Transcribe 2 (12/7)](https://cohere.com/blog/transcribe-2)
- [Hugging Face — cohere-transcribe-2.0-nano 모델 카드](https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano)
