---
title: "AI 콘텐츠 생성: Unsloth Creative Studio 후속 업데이트 — 로컬에서 만든 영상 이어 붙이고 작업 내용 보존"
date: 2027-01-02T07:08:19+09:00
category: "AI 콘텐츠 생성"
slug: "unsloth-creative-studio-0945-local-media-updates"
summary: "이미지·영상·오디오를 내 컴퓨터에서 만드는 Unsloth Creative Studio가 후속 업데이트를 받았다. 모델을 바꾸거나 이미지를 보정할 때 입력한 자료가 사라지던 문제를 고쳤다."
---

## 한줄 요약
**Unsloth**가 12월 31일 저녁(KST) Creative Studio 후속 버전을 공개했다. Creative Studio는 12월 30일 처음 추가된 무료 오픈소스 제작 환경으로, Mac, Windows, Linux에서 이미지, 영상, 음악, 음성을 로컬 모델로 만든다. Unsloth는 이번 버전에 350건 이상의 개선과 수정이 들어갔다고 밝혔다.

## 주요 변경
- **작업 보존:** 모델을 내리거나 이미지를 보정·복원할 때 업로드한 파일과 설정이 더 이상 사라지지 않는다. 다른 영상 모델을 골라도 만들던 영상이 중단되지 않는다.
- **영상 합치기:** 영상 두 개 이상을 선택해 Unsloth 안에서 하나로 합칠 수 있다.
- **전사와 사용량:** 느린 컴퓨터에서 긴 녹음을 글자로 옮기다가 10분 뒤 실패하던 문제를 고쳤다. 로컬 API와 ChatGPT, Claude 등 외부 모델의 사용량도 확인할 수 있다.
- **저장 공간:** RTX 30 이후 그래픽카드에서 SDXL 다운로드 용량이 13.9GB에서 6.9GB로 줄었다. Linux에서는 메모리보다 큰 이미지·영상 모델도 열 수 있다.

## 의미
Creative Studio는 사진의 일부를 동그라미로 표시해 수정하거나, 10초 분량의 음성으로 목소리를 복제하거나, 곡을 보컬과 악기로 나누는 기능까지 한 앱에 담았다. 이번 업데이트는 새 생성 기능보다 **반복 작업 중 결과물과 설정을 잃지 않게 하는 마감**에 가깝다. 로컬 실행이 모든 컴퓨터에서 가볍다는 뜻은 아니며, 목소리를 복제할 때는 허락받은 음성만 사용하라고 Unsloth도 안내한다.

## 출처
- [GitHub — Unsloth v0.1.945-beta](https://github.com/unslothai/unsloth/releases/tag/v0.1.945-beta)
- [GitHub — Unsloth v0.1.944-beta](https://github.com/unslothai/unsloth/releases/tag/v0.1.944-beta)
- [Unsloth Creative Studio](https://unsloth.ai/creative)
