---
title: "AI 콘텐츠: Vidu S3 가중치·코드 공개 — 사진 한 장의 캐릭터와 말로 대화하며 “그 컵 들어봐”를 시키고, 라이브 방송 중 진행자의 옷·배경을 실시간으로 바꾼다. 소비자용 GPU 여러 장으로 1080p 실시간"
date: 2026-12-11T07:20:00+09:00
category: "AI 콘텐츠"
slug: "vidu-s3-open-avatar-editing"
summary: "GensPI가 Vidu S3 계열의 S3-Avatar와 S3-Editing 모델 가중치와 추론 코드를 공개했다(모델 공개 12/7, 발표 12/10). S3-Avatar는 초상 사진 한 장에서 시작해 화면 속 캐릭터와 말로 대화하고, 말하는 도중 물건을 집게 하는 등 실시간 지시를 따른다. S3-Editing은 진행 중인 라이브 스트림이나 녹화 영상에서 옷·배경·스타일을 바꾸면서 원래 움직임을 프레임 단위로 유지한다. 팀은 여러 장의 소비자용 GPU에서 1080p 실시간 출력을 보고했다. Pro·Mini 가중치는 Hugging Face·ModelScope에 Vidu S3 커뮤니티 라이선스로, GitHub엔 브라우저 스튜디오가 함께 올라왔다."
---

## 한줄 요약
‘생성 영상’이 다 만들어진 뒤 보는 결과물에서, **보는 동안 말로 연출하는 실시간 화면**으로 넘어가고 있다. 그걸 직접 돌릴 수 있게 가중치까지 풀었다([PR Newswire, 12/10](https://www.prnewswire.com/news-releases/genspi-release-vidu-s3-for-ai-characters-that-take-direction-in-real-time-302963161.html)).

## 두 모델
- **S3-Avatar:** 초상 사진 한 장 → 화면 속 캐릭터와 음성 대화. “말하면서 물건을 집어” 같은 지시를 실시간으로 따른다. 초점은 **연속성** — 캐릭터가 돌아보고 말해도 같은 얼굴로 알아볼 수 있게.
- **S3-Editing:** 들어오는 영상 스트림에서 옷·인물·배경·화풍을 바꾼다. 예: 진행자가 재킷 뒷면을 보여주려 돌 때, 다른 재킷 사진을 주면 **소매 움직임까지 따라가며** 그 재킷으로 바꿔 보여준다. 녹화 영상에도 쓰고, 한 장면에서 여러 변경을 겹칠 수 있다.

## 성능·공개 범위
- 런칭 시 StreamEval 4개 과제(아바타 대화·아바타 연기·텍스트 지시 편집·참조 이미지 편집) 1위라고 발표(자체 보고).
- 중간에 변화가 있는 63개 장면 비교에서 평가자가 S3-Avatar를 이전 S2-Avatar보다 **3분의 2** 사례에서 선호.
- **여러 장의 소비자용 GPU**에서 Avatar·Editing 모두 1080p 실시간.
- GitHub: 추론 코드, 브라우저 스튜디오, 샘플 입력. Hugging Face·ModelScope: Pro·Mini 가중치, **Vidu S3 Community Model License**(상업 이용 조건은 라이선스 원문 확인 필요).

## 왜 중요한가
- 라이브 커머스·버추얼 진행자·인터랙티브 캐릭터처럼 **‘촬영 없이 라이브’**가 필요한 콘텐츠의 원가 구조를 바꾼다. 특히 S3-Editing은 실제 사람의 움직임은 그대로 두고 의상·배경만 바꾸는 방식이라, 제품 시연 영상을 여러 버전으로 뽑는 데 바로 쓸 만하다.
- 9/22호에서 다룬 S2가 ‘대화하는 캐릭터’였다면, S3는 **지시를 따르는 캐릭터 + 실시간 편집**으로 넓어졌고 무엇보다 직접 호스팅이 가능해졌다.

## 출처
- [PR Newswire — GensPI Release Vidu S3 (12/10)](https://www.prnewswire.com/news-releases/genspi-release-vidu-s3-for-ai-characters-that-take-direction-in-real-time-302963161.html)
