---
title: "디자인: GitHub에서 뜬 ‘Liquid Glass UI’ — 버튼·스위치·슬라이더 하나하나가 뒤 화면을 굴절시키는 WebGL 렌즈. 컴포넌트마다 ‘누르다·합쳐지다·이동하다’ 동사 하나씩, AI용 llms.txt까지"
date: 2026-12-15T07:00:00+09:00
category: "디자인 / UI·UX"
slug: "github-liquid-glass-react"
summary: "bilalgursen/liquid-glass가 지난주 GitHub에서 별 약 4,800개를 더해 6,700개를 넘겼다(MIT). 애플식 ‘리퀴드 글래스’ 느낌을 CSS 흐림이 아니라 WebGL2 굴절 렌즈와 스프링 물리로 구현한 React 컴포넌트 모음으로, 버튼(Press)·비동기 실행 버튼(Merge)·탭(Travel)·밀어서 확인(Drag)·카드(Hold)·메뉴(Grow)·대화상자(Rise)·아코디언(Part)·토스트(Arrive) 등 컴포넌트마다 ‘하는 일’을 동사 하나로 정의했다. shadcn 레지스트리 명령 한 줄로 설치하고, 문서 사이트는 AI 에이전트가 읽을 llms.txt를 제공한다. 요구 사항은 React 19 + Tailwind v4."
---

## 한줄 요약
‘유리 질감’ UI는 많았지만 대부분 **뿌옇게 흐린 배경**이었다. 이 키트는 뒤에 있는 화면을 **실제로 휘게(굴절)** 만든다([GitHub — bilalgursen/liquid-glass](https://github.com/bilalgursen/liquid-glass), [문서](https://liquidglass.onemorethink.dev)).

## 컴포넌트를 ‘동사’로 고른다
| 동사 | 컴포넌트 | 하는 일 |
|---|---|---|
| Press | GlassButton | 포인터 아래서 부풀어 오르는 유리 버튼(투명/틴트) |
| Merge | GlassActionButton | 화살표 ‘물방울’이 눌리면 본체로 녹아들고, 배포 중… → 완료 ✓까지 합쳐진 상태 유지 |
| Travel | GlassTabs | 선택 표시가 렌즈처럼 미끄러져 이동 |
| Drag | GlassSlideToConfirm | 끝까지 밀어야 실행, 중간에 놓으면 튕겨 돌아감 |
| Hold | GlassCard | 테두리가 뒤에 지나가는 내용을 휘게 하는 카드 |
| Grow / Unfold / Open | 메뉴·팝오버·드롭다운 | 버튼에서 그 자리로 ‘자라나는’ 메뉴 |
| Rise / Part / Arrive | 대화상자·아코디언·토스트 | 떠오르고, 갈라지고, 도착하는 움직임 |
- 원칙은 **“기능이 겹치지 않게, 고르는 데 1초”**. 디자인 시스템 문서로 봐도 배울 점이 있는 이름 짓기다.

## 쓰는 법(코드 없이 요약)
- shadcn 레지스트리 명령 한 줄로 추가하거나 폴더째 복사. React 19, Tailwind CSS v4 필요. Vue·Svelte·Solid·Angular는 “곧”.
- 문서 사이트가 **llms.txt**를 제공해, Claude Code·Cursor 같은 에이전트에게 “이 키트로 화면 만들어”라고 시키기 쉽다.

## 왜 뜨나
- 애플이 OS 전반에 ‘리퀴드 글래스’ 디자인 언어를 깐 뒤 웹에서도 같은 질감을 원하는 수요가 커졌다. 그런데 CSS만으로는 굴절·탄성 움직임을 흉내 내기 어렵다.
- 최근 화제였던 ‘AI 티 안 나는 UI’ 흐름과도 맞닿는다. 기본 shadcn 화면은 금방 AI가 만든 티가 나는데, **움직임과 재질**은 차별화가 쉬운 영역이다.

## 체크할 점
- WebGL 렌즈는 화면마다 GPU를 쓴다. 저사양 모바일 성능, 배경 위 글자 대비(가독성), ‘움직임 줄이기’ 설정 대응은 직접 확인할 것.
- 개인 프로젝트이고 별 수가 빠르게 늘었을 뿐, 장기 유지보수는 아직 검증 전이다.

## 출처
- [GitHub — bilalgursen/liquid-glass (MIT)](https://github.com/bilalgursen/liquid-glass)
- [GitTrend — Week 50 (12/7–12/13), +4.8k stars](https://gittrend.io/weekly/2026-W50)
