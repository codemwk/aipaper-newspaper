---
title: "AI 콘텐츠: ElevenLabs, 영상 입모양 보정 ‘Lipsync API’ 출시·‘Dubbing v2.5’ 기본화 — 음성에서 영상 후반작업까지 한 API로"
date: 2026-12-24T06:52:00+09:00
category: "AI 콘텐츠"
slug: "elevenlabs-lipsync-api-dubbing-2-5"
summary: "ElevenLabs가 12월 21일 체인지로그를 통해 사전 녹화 영상의 입모양을 오디오에 맞춰 보정하는 ‘Eleven Lipsync(eleven_lipsync_v1)’ API를 출시하고, ‘Dubbing v2.5’를 앱과 API 기본 모델로 전환했다. 프롬프트로 목소리를 설계하는 ‘Voice Design v4(eleven_ttv_v4)’ API 개방, 실시간 STT 조기 발화 종료(early end-of-turn) 이벤트, 지식베이스 웹 크롤링 마크다운 변환도 함께 포함됐다."
---

## 한줄 요약
**ElevenLabs**가 12월 21일 릴리스에서 영상 립싱크 API(**Eleven Lipsync**)를 정식 개방하고, 다국어 더빙 기본 모델을 **Dubbing v2.5**로 교체했다([ElevenLabs Changelog, 12/21](https://releases.sh/elevenlabs/elevenlabs-changelog)). 음성 합성 회사를 넘어 **영상 로컬라이징·에이전트 음성 파이프라인**을 한 번에 묶는 행보다.

## 이번 업데이트의 핵심 4가지
- **Eleven Lipsync API(`eleven_lipsync_v1`):** 이미 촬영된 영상의 입모양을 원본 또는 새로 교체한 오디오 트랙에 맞춰 자연스럽게 재합성한다. 다국어 더빙이나 대사 수정 시 재촬영 없이 API 파이프라인으로 마감할 수 있다.
- **Dubbing v2.5 기본화:** 앱과 API 모두에서 기존 Dubbing v2를 대체해 기본 더빙 모델로 적용됐다.
- **Voice Design v4(`eleven_ttv_v4`) API 공개:** 텍스트 설명만으로 원하는 음색·화풍의 목소리를 새로 설계하는 최신 보이스 디자인 모델을 개발자가 API로 호출할 수 있게 됐다.
- **음성 에이전트 실전 개선:** 실시간 음성인식(STT)에 **조기 발화 종료(early end-of-turn)** 이벤트를 추가해 대화형 AI 에이전트의 응답 지연을 줄였고, 에이전트 지식베이스용 웹 크롤링에 **마크다운 변환**을 지원하며 신규 에이전트 LLM 2종도 추가했다.

## 콘텐츠·자동화 관점 시사점
- 불과 1년 전만 해도 ‘대본 번역 → TTS 생성 → 별도 툴에서 립싱크 → 영상 재인코딩’으로 3~4개 SaaS를 이어 붙여야 했던 다국어 영상 제작이 이제 **단일 벤더 API 체인**으로 압축되고 있다.
- 특히 12월 중순 기본화된 **Voice Changer v2(48kHz)**와 이번 Lipsync API·Dubbing v2.5가 맞물리면서, 유튜브·강의·마케팅 영상의 글로벌 버전 자동 제작 비용과 공수가 한 단계 더 낮아졌다.
