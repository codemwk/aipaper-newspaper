---
title: "AI 콘텐츠: 4천만 파라미터 TTS ‘Phonon’이 한국어를 한다 — 폰·노트북 CPU로 실시간의 35배 속도, 첫 소리까지 약 5ms. 15개 언어로 확장, 짧은 녹음으로 목소리 복제도. 단, 비상업 라이선스"
date: 2026-12-13T07:20:00+09:00
category: "AI 콘텐츠"
slug: "phonon-tts-korean"
summary: "Gradium이 12/10 온디바이스 TTS Phonon에 한국어·일본어·아랍어·힌디어 등 10개 언어를 추가해 15개 언어가 됐다. 언어별 약 40M 파라미터 모델(gradium/phonon-40m-ko 등)이라 폰·노트북·브라우저 탭에서 CPU로 돈다. M5 Pro 맥북 단일 코어에서 실시간 대비 약 35배, 첫 오디오 약 5ms(개발사 수치). 블라인드 청취에서 9개 언어 78~97% 선호(한국어 비교 대상은 Supertonic 3), Open TTS Leaderboard 명료도에서 10개 중 9개 언어 1위라고 주장. 짧은 녹음으로 음성 복제 가능. PyTorch 없이 도는 러스트 엔진 ptts로 CPU·GPU·애플 뉴럴엔진까지 지원. 라이선스는 CC BY-NC 4.0이라 상업적 사용 불가. 10월 첫 출시 후 HF 다운로드 100만 회."
---

## 한줄 요약
**오프라인으로, 내 기기에서, 한국어로 말하는** 초소형 TTS가 나왔다. 모델 하나가 약 **4천만 파라미터** — 요즘 1~4B급 TTS의 수십 분의 일 크기다([Hugging Face 블로그, 12/10](https://huggingface.co/blog/phonon-15-languages)).

## 무엇이 새로워졌나
- **추가 10개 언어:** 아랍어, 네덜란드어, 핀란드어, 힌디어, 이탈리아어, 일본어, **한국어**, 노르웨이어, 폴란드어, 스웨덴어 → 기존 5개와 합쳐 **15개**.
- **언어별 전용 모델:** `gradium/phonon-40m-ko`처럼 언어마다 따로. 기본 목소리 내장, 추가 목소리는 `gradium/phonon-voices`.
- **음성 복제:** 짧은 녹음으로 목소리를 따라 하거나, Gradium Studio에서 디자인한 목소리 사용.

## 성능 (개발사 주장)
| 항목 | 내용 |
|---|---|
| 속도 | M5 Pro 맥북 **단일 코어**에서 실시간의 약 35배, 첫 오디오 약 5ms |
| 자연스러움 | 블라인드 청취, 10개 중 9개 언어에서 78~97% 선호. 한국어 비교 대상은 Supertonic 3 |
| 명료도 | Open TTS Leaderboard(단어 오류율) 고정 음성·음성 복제 양쪽에서 9개 언어 1위. 2위들은 대개 10~100배 큰 모델 |
- 커뮤니티 반응엔 *“동형이의어(bow 등) 처리는 실패”*라는 지적도 있다. 긴 문장 억양·읽기 규칙은 직접 들어 보고 판단할 것.

## 어떻게 돌리나 (개념)
- **ptts:** PyTorch 없이 도는 **러스트 추론 엔진**. CPU(x86·Arm·브라우저 WebAssembly), GPU(CUDA·Metal·Vulkan·WebGPU), NPU(애플 뉴럴엔진·스냅드래곤)까지.
- 터미널 한 줄(`uvx ptts --lang ko ...`) 또는 파이썬 `ptts.TTS("hf://gradium/phonon-40m-ko", lang="ko")`.
- npm(웹), Swift(아이폰·맥), 안드로이드 패키지, **OpenAI 호환 API 도커 이미지**, Home Assistant 앱까지 제공.
- Hugging Face Space에서 브라우저로 바로 들어 볼 수 있다.

## 라이선스 — 꼭 확인
- **CC BY-NC 4.0**: 연구·**비상업** 용도만 무료. 유튜브 수익화 영상, 유료 앱에 넣는 건 별도 확인이 필요하다.

## 왜 중요한가
- **음성 비서·읽어 주기 기능의 ‘무료 로컬 레이어’.** 클라우드 TTS 비용·지연·프라이버시 없이, Mac mini나 폰에서 알림·브리핑을 한국어로 읽게 만드는 실험이 쉬워졌다. OpenAI 호환 API 도커가 있어 기존 봇에 갈아 끼우기도 수월하다.
- 다만 상업 콘텐츠 제작용이라면 지금은 **유료 상용 TTS가 여전히 필요**하다.

## 출처
- [Hugging Face — Phonon TTS now speaks 15 languages (12/10)](https://huggingface.co/blog/phonon-15-languages)
- [AI Breaking Wire — Phonon TTS adds 10 languages (12/12)](https://aibreakingwire.com/news/phonon-tts-adds-10-languages-reaching-15-with-40m-parameter-models)
