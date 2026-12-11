---
title: "AI 콘텐츠: Ideogram 4.6을 ‘내 GPU’에서 — 9.3B 오픈 웨이트 4.6 Dev 공개. 24GB 그래픽카드 한 장, 15번 연속 고쳐도 얼굴·색이 안 무너진다. 연매출 100만 달러 미만은 상업 이용 무료"
date: 2026-12-12T07:15:00+09:00
category: "AI 콘텐츠"
slug: "ideogram-4-6-dev-open"
summary: "Ideogram이 12/9(현지) 이미지 생성·편집 모델 Ideogram 4.6의 오픈 웨이트판 ‘4.6 Dev’를 Hugging Face에 공개했다. 9.3B 파라미터 플로매칭 트랜스포머(텍스트 인코더 Qwen3-VL-8B, VAE flux2-vae, 12스텝, 최대 4096×4096). bf16 38GB / fp8 21GB / nf4 14GB — fp8·nf4는 24GB GPU 한 장에 들어가고 Apple Silicon·CPU 실행 명령도 안내한다. 한 문장 지시로 한 가지만 바꾸고 나머지는 유지하는 ‘다회 편집’이 강점(인물 사진 15회 연속 편집 시연). ComfyUI 공식 지원, LoRA 학습 예제 포함. 연매출 100만 달러 미만은 상업 이용 가능, API·호스팅 제공과 경쟁 모델 학습 이용은 금지. 앱의 Precise Edit 모드에는 오픈판에 없는 시스템이 추가돼 결과가 다를 수 있다."
---

## 한줄 요약
11/30호에서 다룬 Ideogram 4.6(4K·투명 PNG·마스크 편집)의 **오픈 웨이트판**이 나왔다. 이제 같은 계열 모델을 **내 컴퓨터에서, 사진이 밖으로 나가지 않게** 돌릴 수 있다([Ideogram](https://ideogram.ai/models/4.6-dev)).

> 지난번 저장하신 Ideogram과 이어지는 소식 — 클라우드 전용이던 4.6이 로컬·파인튜닝 가능한 형태로 풀렸다.

## 무엇을 하나
- **“한 번에 하나만 바꾸고 나머지는 그대로.”** 립스틱 색 → 귀걸이 → 니트 색 → 시선 → 선글라스… 인물 사진 한 장에 **15번** 연속 지시를 걸어도 색이 번지거나 얼굴이 바뀌지 않는 시연을 공개했다.
- **텍스트→이미지**도 한 체크포인트에서. 포스터·타이포그래피 예시 다수.
- **Magic prompt:** 짧은 지시를 로컬 모델이 자세한 프롬프트로 바꿔 준다(API 키 불필요, `--no-magic-prompt`로 끔).
- **ComfyUI 공식 지원** — 편집하지 않은 픽셀을 원본으로 되돌리는 Snapback 노드 포함([GIGAZINE](https://gigazine.net/gsc_news/en/20261210-ideogram-4-6-dev/)).
- **LoRA 학습 예제:** 내 제품·캐릭터·스타일을 학습시킬 수 있다.

## 사양
| 항목 | 내용 |
|---|---|
| 구조 | 9.3B 플로매칭 트랜스포머(단일 스트림 34층), 12스텝 |
| 텍스트 인코더 / VAE | Qwen3-VL-8B-Instruct / flux2-vae |
| 해상도 | 최대 4096×4096 |
| 다운로드 | bf16 38GB · fp8 21GB · **nf4 14GB** (fp8·nf4는 24GB GPU 1장) |
| 하드웨어 | NVIDIA·AMD, Apple Silicon·CPU(fp8) |
| 라이선스 | 연매출 100만 달러 미만 상업 이용 가능. API/호스팅 제공·경쟁 모델 학습 금지 |

## 주의
- Nano Banana 3를 이긴 다회 편집 벤치마크는 **호스팅판(Precise Edit 모드 + 비공개 시스템)** 기준이다. 오픈판 결과는 다를 수 있다고 Ideogram이 직접 밝혔다.
- Hugging Face에서 라이선스 동의 후 다운로드.

## 왜 중요한가
- 상품 사진·썸네일을 **조금씩 고쳐 가며** 쓰는 작업(색상 바리에이션, 소품 추가·제거)이 구독료 없이 로컬에서 된다. 브랜드 이미지 자산을 외부 서버에 올리기 꺼려졌다면 특히.
- Mac에서도 fp8로 실행 경로가 안내되지만 속도는 NVIDIA 대비 느릴 것 — 본격 사용은 24GB급 GPU 기준으로 보는 게 현실적이다.

## 출처
- [Ideogram — 4.6 Dev 모델 페이지](https://ideogram.ai/models/4.6-dev)
- [Hugging Face — ideogram-ai/Ideogram-4.6-dev](https://huggingface.co/ideogram-ai/Ideogram-4.6-dev)
- [GIGAZINE — Ideogram 4.6 Dev released (12/10)](https://gigazine.net/gsc_news/en/20261210-ideogram-4-6-dev/)
- [AI Tech Radar JP — Ideogram 4.6 dev & Irodori-TTS v5 (12/10)](https://ai-tech-radar.com/news/2026-12-10-ideogram-irodori-ideogram-4-6-dev-and-irodori-tts-v5-a47110d6/)
