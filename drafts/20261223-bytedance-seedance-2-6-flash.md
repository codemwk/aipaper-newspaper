---
title: "AI 콘텐츠 생성: ByteDance ‘Seedance 2.6 Flash’ API 개방 — 1080p·30초·동기화 오디오를 초당 0.10~0.20달러로, 저해상도 드래프트 모드 폐기"
date: 2026-12-23T06:48:00+09:00
category: "AI 콘텐츠 생성"
slug: "bytedance-seedance-2-6-flash"
summary: "ByteDance가 12월 18~22일 고속·저비용 영상 생성 모델 ‘Seedance 2.6 Flash’ API를 Replicate·OpenRouter·Picsart 등으로 일제히 개방했다. 4~30초 분량의 720p/1080p 영상과 동기화 오디오를 한 번에 뽑으며, 이미지 10장·영상 5개·오디오 5개까지 레퍼런스로 넣을 수 있다. 가격은 720p 초당 약 0.10달러, 1080p 초당 약 0.20달러 수준이며, 기존 저해상도 드래프트 모드는 아예 없앴다."
---

## 한줄 요약
ByteDance가 상하이 Volcano Engine FORCE 행사에서 예고했던 **‘Seedance 2.6 Flash’**를 12월 21~22일 개발자 API와 크리에이티브 툴(Picsart·Replicate·OpenRouter 등)로 전면 개방했다([TechNode, 12/21](https://technode.com/2026/12/21/bytedance-opens-seedance-2-6-api-to-developers-drops-low-resolution-draft-mode/)).

## 무엇이 달라졌나
- **4K 대신 속도와 단가:** 상위 모델 Seedance 2.6이 네이티브 4K 화질에 집중한다면, Flash는 **720p·1080p**로 해상도를 낮춘 대신 생성 속도와 비용 효율을 극대화했다. **4초에서 최대 30초** 클립을 네이티브 동기화 오디오와 함께 출력한다([EmpirioLabs AI](https://empiriolabs.ai/blog/seedance-2-6-flash-api)).
- **강력한 멀티 레퍼런스:** 텍스트 프롬프트와 첫/끝 프레임 지정뿐 아니라, **레퍼런스 이미지 최대 10장, 참조 영상 5개, 오디오 클립 5개**를 동시에 입력해 캐릭터·화풍·음향 일관성을 잡을 수 있다([Replicate](https://replicate.com/bytedance/seedance-2.6-flash)).
- **명확한 종량 단가:** OpenRouter 기준 **720p 초당 약 0.10달러, 1080p 초당 약 0.20달러** 선이다([OpenRouter](https://openrouter.ai/bytedance/seedance-2.6-flash)). 10초짜리 1080p 숏폼 클립 한 편을 약 2달러에 뽑는 계산이다.

## 실무 관점의 시사점
- ByteDance는 이번 API 개방과 함께 **저해상도 드래프트(draft) 모드를 폐기**했다. 흐릿한 시안으로 구도를 확인한 뒤 다시 본 렌더링을 돌리던 2단계 워크플로우 대신, Flash 모델로 곧바로 720p/1080p 본 결과물을 빠르게 반복 생성하라는 전략이다.
- 숏폼 광고, SNS 콘텐츠 대량 제작, 프로토타입 스토리보드처럼 ‘초고화질 1편’보다 ‘빠른 A/B 테스트 20편’이 중요한 팀에는 4K 플래그십보다 Flash API가 훨씬 실용적인 기본값으로 자리 잡을 가능성이 높다.
