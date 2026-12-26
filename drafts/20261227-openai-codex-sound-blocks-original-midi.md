---
title: "AI 컨텐츠: OpenAI Codex ‘Sound’ 연동의 의외의 역효과 — 오리지널 MIDI·악보·트래커(.xm/.mod) 작곡까지 전면 거부, 플러그인을 꺼도 풀리지 않아"
date: 2026-12-27T06:54:00+09:00
category: "AI 컨텐츠"
slug: "openai-codex-sound-blocks-original-midi"
summary: "12월 25일 지면에서 다룬 OpenAI ChatGPT·Codex 사운드 생성 연동 직후, 개발자와 음악가들 사이에서 예상치 못한 반발이 터졌다. 12월 24일 OpenAI Codex GitHub에 올라온 이슈에 따르면 Astra-6.3·Sol 6.2 등 모델이 저작권 없는 오리지널 음악이라도 MIDI·악보·코드·트래커(.xm/.mod) 형태로 작곡해 달라는 요청을 거부하고 Sound 오디오 도구만 쓰라고 강제하고 있다."
---

## 한줄 요약
지난 12월 25일 소개한 OpenAI Codex의 새 **Sound** 기능 연동 직후, Codex 모델들이 **편집 가능한 오리지널 MIDI·악보·트래커 코드 작곡을 전면 거부**하는 부작용이 보고됐다([AI Breaking Wire, 12/25](https://aibreakingwire.com/news/openai-codex-users-report-refusals-to-write-original-midi)).

## 무슨 일이 벌어졌나
- 12월 24일 OpenAI Codex 공식 GitHub 저장소에 사용자 `jasonaicardi`(Codex CLI 0.179.0, Astra-6.3, Pro 100 구독)가 이슈를 열었다. 저작권 있는 곡이 아니라 **완전히 새로운 오리지널 MIDI**를 요청해도 Codex가 작곡을 거부하거나, WAV 오디오를 생성한 뒤 억지로 채보(transcribe)하려 든다는 것이다.
- **플러그인을 꺼도 차단이 남는다:** `config.toml`에서 Sound 플러그인을 비활성화하거나, Linux 환경에서 플러그인·앱·설정을 모두 끈 `codex exec`로 실행해도 `gpt-6.3-astra`, `gpt-6.2-astra`, `gpt-6.2-sol` 모두 4마디 베이스라인 음표 목록이나 `.xm`/`.mod` 트래커 패턴 생성을 거부했다.
- **모델이 밝힌 거부 사유:** 한 사용자가 공유한 Sol 6.2의 응답에는 *“현재 음악 생성 규칙은 오리지널 음악 생성을 편집 가능한 XM 패턴이 아니라 오디오를 출력하는 Sound 도구로 제한한다”*고 명시돼 있었다.

## 왜 ‘완성 오디오(WAV)’는 ‘편집 가능한 음표(MIDI)’를 대체 못 하나
- **용량 제약 프로젝트:** 전체 게임 용량을 16MB 이하로 묶는 레트로·인디 게임이나, 가벼운 인터랙티브 Three.js 웹 프로젝트에서는 오디오 파일 몇 개가 나머지 코드·에셋 전체보다 커진다.
- **동적 인터랙션과 수정:** MIDI나 코드 기반 음표 데이터는 플레이어 행동에 맞춰 템포·악기 파트를 실시간으로 켜고 끄거나 음표 하나만 미세 수정할 수 있지만, 구워진 오디오 파일은 그게 불가능하다.

## 시사점
AI 플랫폼이 전용 멀티모달 도구(Sound)를 붙이면서 모델 시스템 규칙으로 기존 텍스트·코드 기반 생성을 막아버리면, **도구 확장(expansion)이 아니라 기능 퇴행(regression)**이 일어난다. 개발자 생태계에서는 ‘편집 가능한 중간 포맷(MIDI·SVG·JSON)’을 유지할 선택권이 얼마나 중요한지 다시 확인시킨 사건이다.
