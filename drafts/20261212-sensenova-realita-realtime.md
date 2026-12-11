---
title: "AI 콘텐츠: 센스타임 ‘SenseNova Realita’ 오픈소스 — 사진 한 장 + 음성으로 24fps 실시간 디지털 휴먼. 0.7초마다 동작 지시를 바꾸고, 한 번 켜서 24시간 넘게 얼굴·옷이 유지됐다"
date: 2026-12-12T07:25:00+09:00
category: "AI 콘텐츠"
slug: "sensenova-realita-realtime"
summary: "센스타임이 12/11 실시간 인터랙티브 디지털 휴먼 영상 모델 SenseNova Realita의 가중치와 추론 코드를 공개했다. 참조 이미지 + 오디오를 넣으면 24fps 영상을 만들고, 재생 중에 텍스트 동작 지시를 최소 0.7초 간격으로 바꿀 수 있다(17프레임 청크 단위 생성). 실제 인물·만화 캐릭터·동물 모두 가능. 회사 테스트에선 한 번 초기화로 24시간 넘게 연속 생성하며 얼굴·옷·배경이 유지됐다. RTX 5090 8장에서 768p 약 25fps. API는 자체 LLM·TTS를 쓰는 기업용 Basic과 음성인식~LLM~TTS~영상을 묶은 Agent 두 종류, 시간당 59~99위안. 수치는 회사 자체 발표다."
---

## 한줄 요약
영상 생성이 **“렌더링하고 기다렸다가 본다”**에서 **“말 걸면 바로 반응한다”**로 넘어가는 중이다. Realita는 그걸 오픈소스로 풀었다([TPS Report](https://tpsreport.news/news/sensenova-realita-real-time-video-open-source)).

## 무엇을 하나
- **입력:** 참조 이미지 1장 + 오디오. 재생 도중 텍스트로 “컵을 들어 보여 줘”, “생각하는 표정” 같은 동작 지시.
- **두 종류의 프롬프트:** 외모·옷·배경을 고정하는 **Global Prompt**, 동작·표정을 계속 바꾸는 **Motion Prompt**. 정체성은 고정한 채 행동만 바꾸는 구조.
- **대상:** 실제 사람, 3D 만화 로봇, 레서판다까지 시연.
- **실제 테스트(量子位):** Motion Prompt만으로 머그컵 색을 빨강→파랑으로 바꾸고, 가상 라이브커머스 진행자가 상품 상자를 집어 보여 주고 내려놓는 동작을 연속 지시로 수행.

## 어떻게 실시간이 되나
- 언어모델이 다음 토큰을 만들듯 **다음 17프레임(약 0.71초) 묶음**을 이어서 생성 → 그래서 지시 반영 간격이 0.7초.
- 디퓨전을 **4스텝**으로 압축(DMD 증류), FP8 양자화·KV 캐시 재사용·멀티 GPU 병렬.

## 숫자 (센스타임 발표)
| 해상도 | 하드웨어 | 속도 |
|---|---|---|
| 768p | RTX 5090 ×8 | 24.8fps |
| 544p | RTX 5090 ×4 | 27.77fps |

- **API:** Basic(영상만 — 자체 LLM·TTS 보유 기업용), Agent(음성인식→LLM→TTS→영상 일체형, 페르소나·지식베이스·웹검색). Pro 시간당 99위안, Lite 59위안. 대화 중 캐릭터 교체 가능.
- 코드: GitHub `OpenSenseNova/SenseNova-Realita`, 가중치: Hugging Face sensenova 컬렉션.

## 주의
- 24시간 일관성·처리 속도는 **회사 자체 수치**이며 독립 검증 전이다.
- 셀프호스팅도 소비자용 GPU **4~8장**이 필요하다 — 개인보다는 소규모 팀 규모.

## 왜 중요한가
- AI 라이브커머스·상담 아바타·버추얼 진행자가 **24시간 쉬지 않는** 형태로 가능해진다. 센스타임은 이미 시청자 댓글·선물에 반응하는 AI 라이브 방송실을 운영 중.
- “영상 한 편 생성”이 아니라 **“영상 스트림을 대화로 조종”**하는 패러다임은 콘텐츠 자동화의 다음 단계다. 매장 안내·브랜드 캐릭터 같은 용도에서 먼저 쓰일 가능성이 크다.

## 출처
- [TPS Report — SenseNova Realita (12/11, 量子位 보도 인용)](https://tpsreport.news/news/sensenova-realita-real-time-video-open-source)
- [GitHub — OpenSenseNova/SenseNova-Realita](https://github.com/OpenSenseNova/SenseNova-Realita)
