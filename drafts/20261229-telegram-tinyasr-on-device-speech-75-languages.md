---
title: "AI 모델: Telegram ‘TinyASR’ 공개 — 한국어 포함 75개 언어를 기기 안에서 받아쓰는 30~38MiB 음성 인식 모델"
date: 2026-12-29T07:02:07+09:00
category: "AI 모델"
slug: "telegram-tinyasr-on-device-speech-75-languages"
summary: "Telegram이 휴대폰, 데스크톱, 브라우저에서 오프라인으로 실행되는 음성 인식 모델 TinyASR을 GPL-3.0으로 공개했다. 실시간 받아쓰기와 녹음 후 재인식, 문장부호, 단어별 시간 정보를 지원한다."
---

## 한줄 요약
Telegram의 Hugging Face 계정에 온디바이스 음성 인식 라이브러리와 모델 **TinyASR**이 공개됐다. 한국어를 포함한 75개 언어 및 문자 변형을 지원하며, 라이선스는 GPL-3.0이다([Hugging Face](https://huggingface.co/TelegramMessenger/TinyASR), [GitHub](https://github.com/dkaraush/tinyasr), [MLQ.ai](https://mlq.ai/news/telegram-open-sources-tinyasr-75-language-speech-models-of-about-35-mb/)).

## 주요 사양
- 4비트로 압축한 모델 하나는 압축 다운로드 기준 약 30~38MiB이고, 메모리에서는 약 46MB를 사용한다.
- 공개된 자체 측정에서 Galaxy Z Fold7은 실시간의 약 39배, Apple M5 Pro는 약 120배 속도였다.
- 말하는 동안 실시간으로 글자를 보여주고, 녹음이 끝나면 전체 문맥으로 더 정확하게 다시 인식한다. 문장부호, 단어별 타임스탬프, 문단 나누기, 말의 끝 감지를 지원한다.
- 휴대폰과 데스크톱뿐 아니라 WebAssembly를 통해 웹 브라우저에서도 실행된다. Telegram 안드로이드 앱이 실제 적용 사례로 제시됐다.

## 정확도
프로젝트 자체 FLEURS 시험에서는 힌디어, 벵골어, 타밀어에서 Apple의 온디바이스 음성 인식보다 오류가 적었지만 영어, 스페인어, 프랑스어에서는 뒤처졌다고 MLQ.ai는 전했다.

## 활용 관점
음성 메모를 외부 서버로 보내지 않고 텍스트로 바꿔 Obsidian 같은 개인 노트에 저장하려는 경우 작은 로컬 모델이 유용하다. 다만 GPL-3.0이므로 제품에 넣어 배포하려면 라이선스 조건을 확인해야 한다.
