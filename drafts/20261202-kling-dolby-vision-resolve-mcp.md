---
title: "AI 콘텐츠: Kling, AI 영상 생성기 최초로 ‘돌비 비전’ 원클릭 적용 — 단 월 81달러 Premier 이상 요금제만. 같은 날 DaVinci Resolve MCP는 ‘프레임레이트 다른 소리’ 자동 싱크"
date: 2026-12-02T07:25:00+09:00
category: "AI 콘텐츠"
slug: "kling-dolby-vision-resolve-mcp"
summary: "Kling AI가 12/1 돌비와 손잡고 완성된 AI 영상에 돌비 비전(HDR)을 한 번 클릭으로 입히는 기능을 넣었다. 돌비 비전이 AI 영상 생성 플랫폼 안에 들어간 건 처음이라고 두 회사가 밝혔다. Premier·Ultra+·Team 요금제 전용이고, 어떤 모델에 되는지·크레딧 추가 차감·출력 코덱은 공개되지 않았다. 같은 날 오픈소스 DaVinci Resolve MCP 서버(5.7.7~5.7.8)는 24fps 영상과 30fps 녹음을 타임코드로 맞춰 싱크하고, 드라이런 확인 토큰을 타임라인에 묶는 버그 수정을 내놨다."
---

## 한줄 요약
AI 영상의 경쟁 포인트가 ‘얼마나 그럴듯하게 움직이나’에서 **‘납품 품질(화질·색·후반작업)’**로 옮겨 가는 중이다. 이번 두 소식이 그 예다.

## Kling × 돌비 비전
- **무엇:** 생성이 끝난 영상에 돌비 비전을 **클릭 한 번**으로 적용 → 더 밝은 하이라이트, 더 깊은 검정, 풍부한 색([Kling 보도자료, 12/1](https://www.media-outreach.com/news/united-states/2026/12/01/505605/kling-ai-integrates-dolby-vision-for-ai-video-creation/)).
- **누가 쓰나:**
| 요금제 | 돌비 비전 | 월 가격(10/20 기준) |
| --- | --- | --- |
| Standard / Pro | 불가 | 8.80 / 32.56달러 |
| Premier | 가능 | 80.96~376.99달러 |
| Ultra+ | 가능 | 544.99달러 |
| Team | 가능 | 비공개 |
(요금제 범위는 Kling의 X 답글, 가격은 [Camera Not Found](https://cameranotfound.com/news/kling-ai-dolby-vision-hdr) 정리 기준)
- **빈칸:** 어떤 모델에서 되는지, 크레딧을 더 쓰는지, 출력 파일 형식, API 지원 여부 모두 미공개. 전문 컬러리스트가 쓰는 그레이딩·트림 조정 기능 언급도 없다.
- **현실 체크:** HDR은 **돌비 비전을 지원하는 플랫폼·화면에서만** 제대로 보인다. 올릴 곳(유튜브·인스타·광고 매체)이 HDR을 어떻게 처리하는지 먼저 확인할 것.

## DaVinci Resolve MCP 5.7.8 — 에이전트 편집의 ‘현장 버그’
- 개인 개발자(samuelgursky)의 Resolve MCP 서버가 11/30(미국 산지 시간) 두 버전을 냈다([The Reel Stack, 12/1](https://thereelstack.com/lab/kling-dolby-vision-magi-2-free-week-opendesign-go-resolve-mcp-5-7-8-claude-unreal-blocking)).
  - **5.7.8:** 24fps 영상과 30fps 녹음은 싱크가 안 되던 문제 → 소리를 영상 타임코드로 먼저 변환해 맞춘다.
  - **5.7.7:** 드라이런(미리 실행)에서 받은 확인 토큰이, 그 사이 다른 에이전트가 타임라인을 바꾸면 **엉뚱한 타임라인에 적용될 수 있던** 문제 → 토큰을 해당 타임라인에 묶었다.

## 왜 중요한가
- Kling의 HDR은 SNS·광고용 **완성본 품질**을 한 단계 올리지만, 고가 요금제 전용이라 개인 창작자에겐 아직 ‘시험해 볼 기능’ 정도다.
- Resolve MCP 수정은 작아 보여도 교훈이 크다: 에이전트 두 개가 한 프로젝트를 만지면 **“확인한 대상과 실행되는 대상이 달라지는”** 사고가 난다. 영상이든 매매든, 승인 토큰은 대상에 묶어야 한다.
