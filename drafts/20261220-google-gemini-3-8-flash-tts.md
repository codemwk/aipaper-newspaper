---
title: "Google ‘Gemini 3.8 Flash TTS’ 공개 — 132개 언어·지역 방언·2,000+ 보이스 라이브러리, <laugh>·<sigh> 연기 태그와 장문 다화자 일관성 지원"
date: 2026-12-20T07:02:00+09:00
category: "AI 컨텐츠 생성"
slug: "google-gemini-3-8-flash-tts"
summary: "Google이 Gemini Enterprise를 통해 플래그십 음성 합성 모델 ‘Gemini 3.8 Flash TTS’(gemini-3.8-flash-tts)와 고속·저비용 형제 모델 ‘Flash-Lite TTS’를 공개했다. Flash TTS는 132개 언어와 지역 방언을 지원하며 턴 단위 style 지시어 및 <laugh>·<sigh>·<short pause> 같은 인라인 발성 태그에 따라 연기하듯 읽는다. 기본 30종 + 확장 라이브러리 2,000종 이상 보이스와 보이스 디자인·리믹싱·복제(프리뷰)를 제공하며, 수 분짜리 내레이션·다화자 대화에서도 음색과 공간감(room tone)을 안정적으로 유지한다."
---

## 한줄 요약
구글이 스튜디오급 음질과 연기 디렉팅에 초점을 맞춘 플래그십 음성 합성 모델 **Gemini 3.8 Flash TTS**(`gemini-3.8-flash-tts`)와 고속·저비용 모델 **Flash-Lite TTS**를 공개했다([Google Cloud Docs](https://docs.cloud.google.com/gemini/platform/models/gemini/3-8-flash-tts), [AI Weekly](https://aiweekly.co/alerts/google-ships-gemini-38-flash-tts-with-cloning-130-languages)).

## 두 모델의 역할 분담
두 모델은 요청 스키마와 프롬프트 형식이 완전히 같아, 워크로드에 따라 모델 ID만 바꿔 끼우면 된다.

| 구분 | Gemini 3.8 Flash TTS | Gemini 3.8 Flash-Lite TTS |
|---|---|---|
| 강점 | 음질·연기 뉘앙스·방언 정확도 | 고속 처리·저지연·비용 효율 |
| 추천 용도 | 오디오북, 스튜디오 내레이션, 복잡한 다화자 대화, 발성 태그 활용 | 대량 제작, 실시간 보이스 에이전트, 읽기(read-aloud), 보이스 복제 |
| 지원 언어 | **132개 언어** (지역·소수 방언 포함) | **103개 언어** |

## 실무 제작자가 반길 포인트
- **세밀한 연기 지시:** 턴별 `style` 프롬프트뿐 아니라 본문 안에 `<laugh>`, `<sigh>`, `<short pause>` 같은 인라인 발성 태그를 넣어 감정선과 호흡을 제어할 수 있다.
- **장문·다화자 일관성:** 오디오북이나 팟캐스트처럼 길어질수록 기존 TTS에서 자주 무너지던 **음색(timbre)·볼륨·공간감(room tone)**을 수 분 이상 안정적으로 유지하도록 설계됐다.
- **방대한 보이스 생태계:** 기본 30종 외에 **2,000종 이상 큐레이션된 확장 보이스 라이브러리**를 제공하고, 보이스 디자인·리믹싱·복제(Voice replication, 프리뷰)까지 한 API(`GenerateContent`, 스트리밍 지원)로 통합했다.
