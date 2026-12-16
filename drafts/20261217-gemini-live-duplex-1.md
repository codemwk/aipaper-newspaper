---
title: "AI 모델: 구글 ‘Gemini Live Duplex 1’ — 내 말이 끝나길 기다리지 않는 첫 ‘전이중’ 음성 모델. 듣는 중에 “음, 맞아요” 맞장구, 틀리면 말 중간에 끼어들고, 말하면서도 카메라를 계속 본다"
date: 2026-12-17T07:00:00+09:00
category: "AI 모델"
slug: "gemini-live-duplex-1"
summary: "구글이 12/16 실시간 음성·영상 대화 모델 두 개를 냈다. Gemini Live Duplex 1은 보고·듣고·말하기를 동시에 하는 첫 전이중(full-duplex) 모델로, 사용자가 말하는 도중 짧은 맞장구를 치고, 실수를 잡으려 먼저 끼어들며, 말하는 동안에도 카메라·화면을 계속 본다(주로 영어 최적화). Full-Duplex-Bench v1.5 평균 88.4%. Gemini Live 1은 70개+ 언어·2,000개+ 목소리의 상용 음성 에이전트용 후속작으로, 도구 호출 중에도 “찾아볼게요” 반복 없이 자연스럽게 말을 이어가고 Tau-Bench 3.0 Voice 과제 완료율이 79.2%→88.0%. 두 모델 모두 캐시된 입력 95% 할인, 모든 음성에 SynthID 워터마크. AI Studio·Live Interactions API에서 바로 쓸 수 있고, Gemini 앱 모바일의 Gemini Live는 Live 1로 업데이트 중."
---

## 한줄 요약
음성 AI의 마지막 어색함이던 **‘번갈아 말하기’**를 없앴다. 사람처럼 겹쳐 말하고, 맞장구치고, 끼어든다([구글 블로그, 12/16](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/)).

## 두 모델, 역할이 다르다
| | Gemini Live Duplex 1 | Gemini Live 1 |
|---|---|---|
| 용도 | 실시간 ‘협업자’ — 브레인스토밍·토론·화면 보며 피드백 | 상용 음성 에이전트(콜센터 등) 대규모 운영 |
| 핵심 | 보기·듣기·말하기 **동시** | 70개+ 언어, 2,000개+ 목소리 |
| 언어 | 주로 영어 최적화 | 다국어 과제 완료 강화 |
| 수치(구글 발표) | Full-Duplex-Bench v1.5 평균 **88.4%** | Tau-Bench 3.0 Voice **79.2% → 88.0%** |
| 사용처 | AI Studio, Live Interactions API(`gemini-live-duplex-1`) | AI Studio, Gemini API(`gemini-live-1`), Gemini 앱 |

## 전이중이 실제로 뭐가 다른가
- **말 끊김이 없다:** 기존 음성 AI는 듣는 도중 내가 “응”이라고만 해도 말을 멈췄다. Duplex 1은 그런 짧은 반응에 멈추지 않고 생각을 이어간다.
- **적극적으로 듣는다:** 내가 말하는 동안 “음”, “맞아요”, 짧은 웃음 같은 신호를 낸다.
- **먼저 끼어든다:** 실수를 잡거나, 토론에서 반박하거나, 아이디어에 즉석으로 반응하려고 말 중간에 들어온다.
- **말하면서 본다:** 내 영상, 내 음성, Gemini 음성 — 세 트랙을 **한 줄기 스트림**으로 엮어서, 말하는 동안에도 카메라·화면 변화를 놓치지 않는다. 그림을 그리는 걸 보며 실시간으로 정답을 추측하는 데모가 대표적.
- 영상까지 포함한 전이중을 재는 새 벤치마크 **LiveAV-Bench**도 함께 공개.

## 개발자 관점
- 두 모델 모두 **암묵적 컨텍스트 캐싱**: 캐시된 입력 토큰 **95% 할인** → 긴 다중 턴 음성 세션 비용을 낮춘다.
- 비동기 도구 호출, 구글 검색 그라운딩, WebRTC·WebSocket 지원. Agora, LiveKit, Pipecat, Vercel 등 실시간 미디어 플랫폼이 바로 붙는다.
- 모든 음성 출력에 **SynthID** 워터마크. 맞장구가 해로운 말에 ‘동의’처럼 들리지 않도록 별도 안전장치를 뒀다고.

## 왜 중요한가
- 음성 비서가 ‘질문→대답’ 도구에서 **옆에서 같이 생각하는 상대**로 바뀌는 첫 단추다. 발표 연습, 화면 공유 코드 리뷰, 디자인 크리틱처럼 *말이 겹치는* 작업에서 차이가 크다.
- 12/1 알리바바 Qwen-Audio-3.1-Live, 12/15 Fish Audio Realtime1-Mini에 이어 **실시간 음성 모델 경쟁이 ‘전이중’으로 옮겨가는 중**이다. 한국어는 Live 1(다국어) 쪽부터 체감될 가능성이 크다.

출처: [Google 블로그 — Gemini Live 1 & Live Duplex 1](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/)
