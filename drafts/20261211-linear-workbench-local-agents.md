---
title: "AI 도구: Linear ‘Workbench’ 베타 — 이슈에서 대화 한 번으로 드래프트 PR까지. 내 컴퓨터의 Claude Code·Codex를 ‘이미 내는 구독료’로 돌리고, 폰에서 시작·재개도 된다"
date: 2026-12-11T07:50:00+09:00
category: "AI 도구"
slug: "linear-workbench-local-agents"
summary: "이슈 관리 도구 Linear가 12/9 에이전트 작업공간 Workbench를 옵트인 베타로 열었다. Chat 모드는 프로젝트·이슈를 붙여 “오늘 회의에서 먼저 정할 결정은?” 같은 질문에 답하고, Code 모드는 코딩 에이전트에게 버그 조사·수정을 맡겨 드래프트 PR을 열고 diff·테스트 결과를 대화 옆에 보여준다. 클라우드에서 돌리면 Linear AI 크레딧(모델·샌드박스)을, 로컬에서 돌리면 내 컴퓨터의 Codex·Claude Code 구독을 쓰며 Linear 크레딧은 들지 않는다. 연결한 컴퓨터의 로컬 작업은 Linear 모바일 앱에서도 시작·재개할 수 있다. 버그 분류·리뷰 후속 처리를 맡는 Autopilot은 ‘곧 출시’."
---

## 한줄 요약
“메신저(또는 폰)에서 시키면 내 컴퓨터의 에이전트가 PR까지” — 개인이 스크립트로 엮던 흐름을 이슈 트래커가 기본 기능으로 넣었다([Linear Docs — Workbench](https://linear.app/docs/workbench)).

## 무엇을 하나
- **Chat:** 프로젝트·이슈를 맥락으로 붙여 질문. 예: “5분 뒤 출시 점검 회의. 먼저 논의할 결정 3개를 우선순위대로, 막힌 이유와 이슈 링크까지. 아무것도 바꾸지 마.”
- **Code:** 코딩 에이전트가 버그를 조사하거나 변경을 구현해 **드래프트 PR**을 열고, diff·테스트 결과·에이전트 요약을 대화 옆 분할 화면에 띄운다.
- **비동기:** 맡겨 두고 딴 일. 에이전트가 입력이 필요하면 ‘Needs input’ 표시·알림. 스누즈 ‘주의가 필요할 때까지’, 자동 보관 기간 설정.
- **MCP 커넥터:** 작성창에서 도구 연결, 커스텀 MCP URL도 가능.

## 클라우드 vs 로컬 — 비용 구조
| | 클라우드 코딩 | 로컬 코딩 |
|---|---|---|
| 어디서 | Linear 클라우드 환경(내 PC 꺼져도 진행) | 연결한 내 컴퓨터(잠들면 일시정지) |
| 에이전트 | Linear 코딩 에이전트, 모델 선택 | **Codex 또는 Claude Code** |
| 비용 | Linear AI 크레딧(모델+샌드박스). 내 API 키를 쓰면 모델비는 공급자, 샌드박스는 크레딧 | **내 기존 구독**, Linear 크레딧 0 |
- Workbench 켜기·Chat은 요금제에 포함. 새 코딩 대화는 이슈가 공유돼 있어도 **비공개**.
- 컴퓨터를 연결해 두면 **Linear 모바일 앱에서 로컬 코딩 대화를 시작·재개** — 실제 작업은 집 컴퓨터에서 돈다.

## 아직 아닌 것
- **Autopilot**(버그 분류, 프로젝트 결정, 리뷰 후속 처리 자동화)은 ‘곧 출시’ 단계([AI Primer](https://www.ai-primer.com/creative/stories/linear-agent-workspace-launch)).

## 왜 중요한가
- 에이전트 비용의 큰 줄기가 “도구마다 크레딧”에서 **“내가 이미 낸 구독을 여러 도구가 빌려 쓰기”**로 옮겨 가고 있다(12/10호 OpenWorker, 이번 주 AI 에이전트 주간 트렌딩 1위 orca도 같은 방향).
- 1인 개발자라면 이슈 = 할 일 목록, Workbench = 위임 창구, 맥 미니 = 실행기라는 구성이 가능하다. 다만 컴퓨터가 잠들면 멈추니 상시 실행 머신의 절전 설정을 먼저 확인할 것.

## 출처
- [Linear Docs — Workbench](https://linear.app/docs/workbench)
- [AI Primer — Linear launches an agent workspace (12/9)](https://www.ai-primer.com/creative/stories/linear-agent-workspace-launch)
