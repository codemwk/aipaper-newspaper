---
title: "Meta, 32GB 메모리에서 100만 컨텍스트 돌리는 30B 로컬 에이전트 모델 ‘Muse Glimmer 1.5’ Apache 2.0 공개"
date: 2026-12-20T07:04:00+09:00
category: "AI 모델 업데이트"
slug: "meta-muse-glimmer-1-5-local-30b"
summary: "Meta가 12/18 300억 파라미터(30B) 오픈웨이트 멀티모달 에이전트 모델 ‘Muse Glimmer 1.5’를 Apache 2.0 라이선스로 공개했다. 100만(1M+) 토큰 컨텍스트와 이미지·영상 네이티브 입력을 지원하면서도, 4비트 양자화(INT4/NVFP4) 시 가중치 약 17.4GB + 드래프터 1.9GB로 32GB RAM/VRAM 환경(Apple Silicon macOS 26.2+, NVIDIA CUDA, AMD ROCm)에 올라간다. 함께 공개된 ‘muse-inference’ CLI 세 줄로 툴 콜링과 멀티 세션을 지원하는 로컬 OpenAI 호환 서버(localhost:8000)를 즉시 띄울 수 있다."
---

## 한줄 요약
클라우드 API 비용과 프라이버시 부담 때문에 로컬 에이전트 모델을 찾던 사용자에게 반가운 소식이다. Meta가 **32GB 메모리 장비에서 100만 토큰 컨텍스트와 툴 콜링을 돌릴 수 있는 30B 오픈웨이트 모델 ‘Muse Glimmer 1.5’**를 상업적 이용이 자유로운 **Apache 2.0**으로 공개했다([Hugging Face](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B), [SEN-X, 12/19](https://senx.ai/news/2026-12-19-daily-ai-news)).

## 실용 스펙 요약
- **크기와 메모리 요구량:** 30B 밀집(dense) 멀티모달 모델. 원본 BF16은 약 60GB가 필요하지만, **4비트 양자화(INT4 / NVFP4) 버전은 가중치 약 17.4GB + 드래프터 1.9GB** 수준으로 32GB 통합 메모리 맥(Apple Silicon, macOS 26.2+)이나 32GB VRAM GPU(NVIDIA CUDA, AMD ROCm)에 여유 있게 들어간다.
- **1M+ 컨텍스트 & 멀티모달:** 100만 토큰 이상의 긴 문맥과 이미지·영상 네이티브 입력을 지원해, 로컬 코드베이스·대형 PDF·스크린 녹화 분석 에이전트에 적합하다.
- **설치·실행 마찰 최소화:** Meta가 함께 낸 `muse-inference` 런타임(12/19 v0.1.0rc7 이미지 지원 추가)을 설치해 `pull` → `serve`만 치면 **`localhost:8000`에 OpenAI 호환 API 서버**가 뜨며 툴 콜링과 멀티 세션을 바로 쓸 수 있다.

## 왜 벤치마크보다 실무 의미가 큰가
기존 오픈웨이트 모델은 로컬에 올리려면 컨텍스트를 수만 토큰으로 깎거나, 툴 콜링·멀티모달 중 하나를 포기해야 하는 경우가 많았다. **32GB급 개인 워크스테이션 + Apache 2.0 + 1M 컨텍스트 + 전용 추론 CLI** 조합이 갖춰지면서, Obsidian 볼트나 민감한 로컬 매매 로그·개인 문서를 외부 클라우드로 보내지 않고 에이전트에 물리는 선택지가 한층 현실화됐다.
