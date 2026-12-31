---
title: "AI 모델: Alibaba ‘Qwen-Audio-4’ — 어려운 작업은 뒤에서 처리하고 음성 대화는 계속하는 API 모델"
date: 2027-01-01T07:08:58+09:00
category: "AI 모델"
slug: "alibaba-qwen-audio-4-live-speech-models"
summary: "Alibaba가 실시간 대화, 음성 인식, 음성 합성을 맡는 Qwen-Audio-4 모델 세 종을 공개했다. 다운로드할 수 있는 가중치 없이 Alibaba의 API로 제공된다."
---

## 한줄 요약
Alibaba Qwen 팀은 12월 30일 음성 모델 **Qwen-Audio-4** 세 종을 공개했다. 실시간 대화용 Live, 음성을 글로 바꾸는 ASR, 글을 음성으로 읽는 TTS로 구성되며 모두 Alibaba가 운영하는 API로만 제공된다.

## 주요 기능
- **동시 대화:** Live는 들으면서 동시에 말할 수 있다. 앞단의 음성 모델이 간단한 요청에 답하고, 어려운 일은 뒤쪽의 추론 모델로 넘긴다. 그동안 사용자는 대화를 이어가거나 요청을 수정·취소할 수 있다.
- **작업 위임:** 개발자는 작업을 넘기지 않거나, Alibaba가 지정된 모델에 맡기거나, 자신의 애플리케이션이 처리한 뒤 결과를 돌려주는 방식 중 하나를 고른다.
- **언어:** ASR은 153개 언어를 지원하고 화자를 구분한다. TTS는 138개 언어와 24개 방언을 지원하며 목소리와 말투를 따로 조절한다.
- **비용:** MarkTechPost에 따르면 Live의 활성 세션은 분당 0.039달러이고, 대기 모드에서는 절반이다. 대기 모드에서도 오디오는 계속 전송해야 한다.

## 의미
음성 비서가 검색이나 예약처럼 시간이 걸리는 일을 처리하면 대화가 끊기기 쉽다. Qwen-Audio-4는 **대화하는 역할과 실제 일을 처리하는 역할을 나눠** 이 문제를 줄인다. 로컬에서 음성을 처리해야 하는 사용자는 가중치가 공개되지 않았다는 점을 고려해야 한다.

## 출처
- [MarkTechPost (12/31)](https://www.marktechpost.com/2026/12/31/qwen-audio-4-live-asr-tts/)
- [TechNode (12/30)](https://technode.com/2026/12/30/alibaba-launches-qwen-audio-4-models-trained-partly-on-its-own-ai-chips/)
