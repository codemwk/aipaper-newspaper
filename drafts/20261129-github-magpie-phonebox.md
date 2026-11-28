---
title: "GitHub 트렌드: ‘구독 한도’가 새 관리 대상이 됐다 — 결제한 AI 플랜을 한 풀로 묶는 magpie, 남은 한도·승인 요청을 폰 화면에 띄우는 PhoneBox"
date: 2026-11-29T07:35:00+09:00
category: "GitHub 트렌드"
slug: "github-magpie-phonebox"
summary: "이번 주 GitHub에서 뜬 두 프로젝트는 같은 고민에서 나왔다: Claude·ChatGPT·Copilot·GLM·Kimi 등 여러 AI 구독을 쓰는데 한도는 따로 놀고, 에이전트는 묶인 플랜만 쓴다. magpie(약 4.3만 스타, 주간 +2.5천, MIT)는 결제한 플랜들을 로컬 게이트웨이 하나로 모아 어떤 에이전트든 쓰게 하고, 한도가 떨어지면 다음 계정으로 넘긴다. PhoneBox(11/7 생성, 약 8.3천 스타, MIT)는 안 쓰는 안드로이드 폰을 책상용 패널로 바꿔 Claude·Codex 남은 한도·리셋 시각·소진 속도 예측과 에이전트 승인 버튼을 띄운다."
---

## 한줄 요약
에이전트를 여러 개 쓰는 사람에게 이제 부족한 건 모델이 아니라 **한도**다. 그걸 모으고(magpie), 보이게 하는(PhoneBox) 도구가 동시에 떴다([GitTrend 48주차](https://gittrend.io/weekly/2026-W48)).

## magpie — “모든 플랜을 한 풀로, 어떤 에이전트에서든”
- **문제:** Claude Max는 Claude Code에서만, ChatGPT Pro는 Codex에서만. 에이전트마다 설정 파일·키·주소가 따로라 산 구독이 한 곳에 묶인다.
- **해법:** 앱 하나 + **내 PC 안의 로컬 게이트웨이**. 로그인된 구독(Claude·ChatGPT·Copilot·Gemini·Grok), 키로 파는 코딩 플랜(GLM·Kimi Code 등), 종량제 키, 로컬 모델을 모두 등록하면 어떤 에이전트든 그중 아무 모델이나 고를 수 있다. 예: Claude Code를 ChatGPT Pro 위에서, Codex를 Claude Max 위에서.
- **한도 소진 시 자동 승계:** 같은 제공자의 다음 계정, 또는 미리 묶은 ‘라우팅 그룹’의 다른 모델로 넘어가 에이전트는 에러를 보지 못한다. 계정이 하나뿐이면 넘길 곳이 없어 그대로 에러.
- **개인정보:** 설정에서 켜면 프롬프트 속 키·비밀번호·이메일을 **내 PC에서 가린 뒤** 보내고 답변에서 되돌린다(기본은 꺼짐). 에이전트들의 로그인 파일·키체인을 읽어 구독을 찾는데, 이것도 끌 수 있다.
- 맥·윈도우·리눅스·도커·Termux, 지원 에이전트 수십 종(Claude Code, Codex, Gemini CLI, Cursor CLI, Zed, Cline 등). 9/23 생성, 오늘(11/29, 서울) 새벽에도 새 릴리스가 나왔다.

## PhoneBox — 옛 폰을 ‘에이전트 계기판’으로
- 안드로이드 5+ 폰 + PC용 작은 에이전트(USB 또는 Wi-Fi, 클라우드·계정 불필요). 브라우저 편집기에서 위젯 140개·템플릿 30개로 화면을 꾸민다.
- **AI 코딩 위젯:** Claude·Codex·Antigravity **남은 한도, 리셋 시각, 소진 속도 예측**, 로컬 Claude Code·Codex·OpenCode 세션(모델·시간·토큰), GitHub 리뷰·CI 상태.
- **폰에서 승인:** 옵트인하면 Codex·Claude Code·OpenCode의 권한 요청에 폰에서 **허용/거부**를 누른다.
- 그 밖에 PC 상태(CPU·GPU·RAM), 단축키·매크로, 음악, 날씨·캘린더, 웹후크·Home Assistant. 최신 v0.9.32(11/28, 서울). 윈도우 실행 파일은 아직 코드 서명 전이라 경고가 뜰 수 있다.

## 왜 중요한가
- 지난번 저장하신 **orca·headroom(토큰 절약·다중 에이전트 운영) 기사와 이어지는 소식**이다. 절약 다음 단계는 **여러 구독을 하나의 예산처럼 굴리는 것**.
- 여러 전문 봇 + Mac mini 상시 가동 환경이라면, magpie는 “한 플랜이 막혀도 작업이 안 멈추는” 장치, PhoneBox는 KWGT 위젯처럼 **한도·승인 대기를 한눈에 보는 보조 화면** 아이디어로 참고할 만하다.
- 주의: 여러 구독을 다른 에이전트에서 돌려 쓰는 것이 각 서비스 약관상 허용되는지는 서비스마다 다르다. magpie는 로그인 정보를 읽는 도구이니 설치 전 권한 설정을 확인할 것.

출처: [yetone/magpie](https://github.com/yetone/magpie) · [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) · [GitTrend W48](https://gittrend.io/weekly/2026-W48)
