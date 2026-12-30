---
title: "AI 콘텐츠 생성: Kandinsky3D 공개 — 이미지 한 장으로 재질까지 입힌 3D 물체 생성"
date: 2026-12-31T07:11:50+09:00
category: "AI 콘텐츠 생성"
slug: "kandinsky3d-image-to-3d-pbr"
summary: "ai-forever가 이미지에서 3D 형태와 물리 기반 재질을 만드는 Kandinsky3D를 공개했다. 결과는 GLB 파일로 내보낼 수 있다."
---

## 한줄 요약
**ai-forever**가 12월 30일(KST) GitHub에 **Kandinsky3D**를 공개했다. 이미지 한 장에서 삼각형 메시로 된 3D 형태를 만들고, 빛의 반사를 고려하는 물리 기반 렌더링(PBR) 질감을 입혀 GLB로 저장한다([GitHub](https://github.com/ai-forever/Kandinsky3D)).

## 주요 기능
- **두 단계 생성:** 먼저 물체의 전체 형태를 만들고, 두 번째 단계에서 더 자세한 표면을 복원한다. 이후 메시를 수리하고 단순화한다.
- **질감:** 기본 색상 맵과 금속성·거칠기 맵을 만든다. Blender를 이용해 텍스처 작업을 수행한다.
- **라이선스:** 저장소와 형태·질감 모델 가중치 모두 Apache 2.0이다([형태 모델](https://huggingface.co/ai-forever/Kandinsky3D-geo), [질감 모델](https://huggingface.co/ai-forever/Kandinsky3D-tex)). 일반 사진의 배경을 자동 제거할 때는 별도의 RMBG-2.0 모델을 사용한다.
- **실행 조건:** NVIDIA GPU가 필요하다. 개발팀은 약 900개 물체에 대한 자체 시험에서 NVIDIA H100 기준 형태 생성 시간이 중앙값 105.6초, 최대 그래픽 메모리가 37.4GiB였다고 밝혔다. 메모리 사용량을 줄이는 대신 속도를 늦추는 설정이 있다.

## 의미
3D 에셋은 모양을 만든 뒤 재질을 입히는 데에도 시간이 든다. Kandinsky3D는 **이미지에서 게임이나 웹에 넣을 수 있는 파일까지** 이어지는 과정을 공개했다. 다만 개발팀 스스로 16GB GPU가 모든 입력을 처리한다고 보장할 수 없다고 적어, 개인용 PC보다는 고성능 GPU 환경에 맞는다.
