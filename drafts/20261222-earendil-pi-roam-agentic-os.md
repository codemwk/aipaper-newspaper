---
title: "오픈소스 하네스 Pi 개발사 Earendil, 2,500만 달러 투자 유치와 함께 ‘Pi Roam’ 공개 — 여러 사람이 원격으로 함께 쓰는 에이전트 OS"
date: 2026-12-22T07:02:00+09:00
category: "GitHub 트렌드"
slug: "earendil-pi-roam-agentic-os"
summary: "미니멀한 오픈소스 LLM 하네스 ‘Pi’를 키운 빈 기반 스타트업 Earendil이 12월 21일 USV·Accel·Balderton 주도로 2,500만 달러 시드 투자를 유치하고, 여러 사용자가 장기 실행 AI 에이전트를 원격으로 공동 운영할 수 있는 오픈소스 플랫폼 ‘Pi Roam’을 공개했다. 에이전트 하네스가 개발자 개인 터미널 도구를 넘어 팀 단위 운영체제(OS)로 진화하는 흐름을 보여 준다."
---

## 한줄 요약
오픈소스 코딩·에이전트 하네스 **Pi**를 만든 **Earendil**이 2,500만 달러 시드 투자를 발표하며, 장기 실행 에이전트를 여러 사람이 원격·협업 환경에서 다루는 오픈소스 에이전트 OS **‘Pi Roam’**을 12월 21일 출시했다([TechCrunch, 12/21](https://techcrunch.com/2026/12/21/earendil-releases-pi-roam-an-open-source-agentic-operating-system/)).

## 왜 ‘Pi’가 개발자들 사이에서 떴나
- Pi는 올해 4월 Mario Zechner가 Earendil에 합류하며 가져온 **초경량·고커스터마이징 오픈소스 LLM 하네스**다. 에이전트 붐을 일으킨 OpenClaw 역시 Pi 위에서 만들어졌고, 창시자 Peter Steinberger가 엔젤 투자자로 참여했다.
- **검증된 효율:** Databricks의 여름 연구에서 다양한 LLM에 걸쳐 가장 효과적인 하네스 중 하나로 꼽혔고, 최근 한 비교 연구에서는 **같은 모델로 같은 코딩 과제를 풀 때 Claude Code가 Pi보다 비용이 2배 들었지만 성공률은 통계적 차이가 없었다**고 보고됐다.
- Shopify CEO Tobi Lutke가 “유닉스 컴퓨팅을 가능하게 한 초기 표준 같다”고 평했고, DeepSeek·Cloudflare·Vercel·Hugging Face가 Pi 위에서 개발하며 Microsoft·Salesforce·Nvidia·Adobe도 통합했다.

## Pi Durable에서 Pi Roam으로
- 지난 10월 장기 실행 에이전트를 지원하는 **Pi Durable**을 공개해 **주당 240만 회** 다운로드에 도달했다.
- 이번에 나온 **Pi Roam**은 한 단계 더 나아가, 로컬 터미널 안에 갇혀 있던 장기 실행 에이전트를 **원격에서 여러 사람이 역할(role)과 권한(permission)을 나눠 함께 운영**하게 해 준다.
- 공동창업자 Armin Ronacher는 이를 “앱을 띄워 놓고도 스스로 다른 작업 경험으로 재프로그래밍할 수 있으면서 보안 권한을 지키는 **에이전트 운영체제**”라고 설명했다.

## 실전 시사점
지난번 저장하신 ECC·OpenHarness·LYIO 계열 에이전트 하네스 흐름과 맞닿아 있는 소식이다. 특정 모델 회사에 묶이지 않고(model optionality) 토큰 비용을 줄이면서도, 이제는 **“내 노트북 터미널 1개”에서 “팀이 원격으로 붙는 공유 에이전트 공간”**으로 하네스 경쟁의 무대가 넓어지고 있다.
