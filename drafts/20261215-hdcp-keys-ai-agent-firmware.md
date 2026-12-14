---
title: "새로운 각도: AI 에이전트가 모니터 펌웨어 814개를 뒤져 HDMI 복제 방지(HDCP 2.x) 비밀 키 12개를 찾았다 — 31개 브랜드 303개 모델, 한성·프리즘코리아도 포함. ‘싸고 끝없는 전수 조사’가 보안의 판을 바꾼다"
date: 2026-12-15T07:00:00+09:00
category: "새로운 각도"
slug: "hdcp-keys-ai-agent-firmware"
summary: "Binary Ninja(Vector 35)의 연구원 쉬성 리가 12/10 공개한 연구. 스마트 TV식 시청 추적이 모니터에도 있는지 AI에게 펌웨어를 보게 했다가, 공개 업데이트 파일 안에 HDMI 영상 암호화(HDCP 2.x)용 수신기 인증서와 개인 키가 들어 있는 것을 우연히 발견했다. 에이전트에게 ‘가능한 한 전부’ 모으라고 시키자 814개 펌웨어, 31개 브랜드 303개 모델에서 유효한 키 12개가 나왔다(삼성 71, LG 68, ASUS 27개 모델 등). 실제 모니터 2종이 유출 키로 인증하는 것을 확인했고, 다른 비밀값까지 확보해 FPGA 보드로 보호된 HDMI 영상을 복호화했다. 폐기(revocation) 제도는 한 번도 쓰인 적이 없고, 쓰면 정품 모니터 주인들이 넷플릭스 재생을 잃는다."
---

## 한줄 요약
이번 이야기의 주인공은 HDMI가 아니라 **“사람이라면 지루해서 안 했을 전수 조사를 AI가 해 버렸다”**는 사실이다([Binary Ninja 블로그, 12/10](https://binary.ninja/2026/12/10/breaking-hdcp-2x-keys-in-the-firmware.html)).

## 무슨 일이 있었나
- **시작은 엉뚱한 질문:** 스마트 TV처럼 모니터도 화면 내용을 인식해 보고하는지(ACR) 궁금해 ChatGPT에게 펌웨어를 살펴보게 했다. 그런 기능은 없었는데, 대신 **HDCP 수신기 인증서 + 짝이 맞는 개인 키**가 보였다.
- **확인:** 인증서에 라이선스 기관(DCP)의 유효한 서명이 있고, 개인 키가 공개 키와 맞았다. 실제로 작동하는 ‘신원’이다.
- **전수 조사:** “공개된 모니터 펌웨어를 최대한 모아 체계적으로 검사하라.” → **814개 펌웨어, 31개 브랜드 303개 모델, 서로 다른 키 12개.** 어떤 키는 인증서 바로 옆에 있었고, 소니 INZONE M9 II처럼 암호화된 저장 영역 안에 숨은 것도 에이전트가 압축을 풀고 같은 파일 안의 복호화 상수를 찾아 꺼냈다.
- **실물 검증:** HDMI 핀에 로직 분석기를 물려 인증 과정을 캡처 — Pixio PX278 Wave, 삼성 U32J590이 유출된 신원을 실제로 사용. Pixio는 확인 후 수정 중이라고 답했다. LG 27GR83Q-B는 펌웨어 속 키와 다른 인증서를 썼다(LG도 확인).
- **끝까지:** HDCP의 또 다른 전역 비밀값(LC128)을 OnePlus 7 Pro의 보안 영역 앱을 공략해 회수, FPGA 개발 보드로 수신기를 만들어 **보호된 HDMI 영상을 복호화**했다.

## 영향받은 브랜드(모델 수)
| 브랜드 | 모델 수 |
|---|---|
| 삼성 | 71 |
| LG | 68 |
| ASUS | 27 |
| 기가바이트/AORUS | 18 |
| HP, I-O DATA | 각 13 |
| MSI | 11 |
| **한성** | 9 |
| **프리즘코리아**, 델, 에이서, 에일리언웨어 등 | 각 1 |
- 같은 키가 여러 모델에 퍼진 것은 동일한 스케일러 칩이나 부품에 키가 미리 들어 있었기 때문으로 추정된다.

## 왜 고치기 어려운가
- HDCP에는 유출된 신원을 **폐기 목록**에 올리는 제도가 있다. 그런데 공개된 HDCP 2.x 폐기 목록은 **비어 있다** — 한 번도 쓰인 적이 없는 듯하다.
- 폐기하면 그 키를 쓰는 **정품 모니터**가 맥·넷플릭스의 보호 콘텐츠를 못 띄우게 된다. 새 개인 키를 펌웨어 업데이트로 보내면 또 추출당한다.
- DCP는 제보를 접수했지만 “외부와 논의하지 않는다”고만 답했다. 라이선스 계약상 기밀 유출엔 100만 달러 손해배상 조항이 있다.

## 새로운 각도: 보안의 ‘비용 곡선’이 바뀌었다
- 814개 펌웨어를 받아 풀고, 형식을 해독하고, 키를 검증하는 일은 예전엔 몇 주짜리 노가다였다. 이제 **‘끝까지 다 뒤져’라는 한 문장**이다. 공격자도 똑같이 할 수 있다.
- 공개 배포 파일(펌웨어, 앱 번들, 설치 파일)에 비밀을 넣어 두는 관행은 이제 “언젠가 누가 찾겠지”가 아니라 **“곧 누군가의 에이전트가 찾는다”**로 봐야 한다.
- 개인에게 주는 교훈도 같다. 봇 설정 파일·스크립트 저장소에 API 키를 넣어 둔 채 공개하는 실수는, 에이전트 시대엔 발견까지 걸리는 시간이 훨씬 짧다.

## 출처
- [Binary Ninja — Breaking HDCP 2.x, Part 1: Keys in the Firmware (12/10)](https://binary.ninja/2026/12/10/breaking-hdcp-2x-keys-in-the-firmware.html)
- [Tom's Hardware — AI agent cracks HDMI video encryption](https://www.tomshardware.com/tech-industry/cyber-security/ai-agent-cracks-hdmi-video-encryption-with-private-keys-pulled-from-monitor-firmwares-intercepts-and-records-4k-netflix-video-keys-decrypt-hdcp-2-x-protected-hdmi-video-revoking-them-could-cut-off-owners-of-up-to-303-models)
- [TechSpot — monitor makers left the keys in plain sight](https://www.techspot.com/news/114943-hdcp-2x-copy-protection-cracked-keys-ai-agent.html)
