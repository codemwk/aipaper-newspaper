---
title: "AI 도구: Claude Cowork의 ‘Dispatch’ 종료 — 폰으로 내 컴퓨터에 일 시키던 기능이 사라지고 ‘클라우드 Cowork’로 일원화. 예약 작업은 더 이상 내 PC에서 안 돈다. 메모리·대화는 최소 30일 안에 내보내야"
date: 2026-12-12T07:50:00+09:00
category: "AI 도구"
slug: "claude-dispatch-retired"
summary: "Anthropic이 12/11 Claude Cowork의 Dispatch를 모든 사용자에게 종료했다. Dispatch 메시지는 더 이상 보낼 수 없고, Dispatch로 만든 예약 작업은 사용자 컴퓨터에서 실행되지 않는다. 대신 Cowork가 클라우드에서 돌기 때문에 웹·데스크톱·모바일 어디서든 작업을 시작·확인할 수 있다. Dispatch 메모리·대화·작업 목록은 자동 이전되지 않으며, 데스크톱 앱 설정에서 최소 30일간 내려받거나(모든 플랜) 비공개 프로젝트로 복사(Pro·Max·Ultra)할 수 있다. 로컬 파일·브라우저·컴퓨터 사용은 여전히 데스크톱 앱이 켜져 있어야 하고, 작업을 내 컴퓨터에서만 돌리고 싶다면 Claude Code 데스크톱을 쓰라고 안내한다."
---

## 한줄 요약
“밖에서 폰으로 시키면 집 컴퓨터가 일한다”던 Dispatch가 끝났다. Anthropic의 답은 **“이제 작업 자체가 클라우드에서 돈다”**다([Claude 체인지로그, 12/11](https://claude.com/changelog/dispatch-is-now-retired)).

## 무엇이 바뀌었나
- **Dispatch 전면 종료:** 메시지 전송 불가, Dispatch로 만든 **예약 작업은 내 컴퓨터에서 더 이상 실행되지 않음.**
- **대체:** 클라우드 Cowork(또는 Projects 베타). 노트북을 닫아도 계속 돌고, 예약 작업은 기기가 꺼져 있어도 실행. 같은 세션을 데스크톱·웹·모바일에서 이어 본다([도움말](https://support.claude.com/en/articles/15520349-use-claude-cowork-on-web-desktop-and-mobile)).
- **데이터는 자동 이전 안 됨:** 설정 > Desktop app에서 Dispatch **메모리·대화·작업 목록**을 내려받기(모든 플랜) 또는 비공개 프로젝트로 복사(Pro·Max·Ultra). 옵션은 종료 공지 후 **최소 30일**.

## 클라우드 Cowork의 경계선
| 기능 | 데스크톱 앱 꺼져 있을 때 |
|---|---|
| 작업 시작·확인·수정, 커넥터, 스킬, 예약 작업 | ✅ 클라우드에서 동작 |
| 로컬 폴더 읽기·쓰기 | ❌ (세션은 계속 돌지만 파일에 못 닿음) |
| 브라우저 사용·컴퓨터 사용 | ❌ |
| 로컬 MCP 서버가 든 플러그인 | ❌ |

- Pro·Max·Ultra는 10/6부터 새 Cowork 작업이 무조건 클라우드에서 돈다(‘내 컴퓨터에서만’ 옵션 삭제). 오늘 Dispatch 종료로 마지막 로컬 경로가 정리된 셈.
- **내 컴퓨터에서만 돌리고 싶다면:** Claude Code 데스크톱. Cowork 작업은 ‘Download task data’ → 폴더를 Claude Code로 열고 `/port-task-data`.

## 같은 주 Claude 변화
- 12/11: 상태 페이지 가동률을 **성공한 요청 비율**로 계산(API 모델군·claude.ai·Claude Code 별도).
- 12/10: Claude Duet 정식 출시(전날 호 참고). 12/9: 앱이 “도구 아직 실행 중”을 알리고 결과를 나중에 보내면 Claude가 기다리지 않고 계속 일하는 **비동기 도구**.

## 왜 중요한가
- Dispatch에 **아침 정리·알림 같은 예약 작업**을 걸어 두었다면 오늘부터 조용히 멈췄을 수 있다. 클라우드 Cowork 예약 작업으로 다시 만들어야 하고, 로컬 파일(예: 맥 미니의 Obsidian 볼트)이 필요한 작업은 데스크톱 앱이 켜져 있어야 한다.
- 흐름은 분명하다. **에이전트의 실행 위치가 내 기기 → 클라우드로** 이동 중이고, 로컬 자원은 ‘앱이 켜져 있을 때만 빌려 쓰는’ 주변 장치가 된다.

## 출처
- [Claude — Dispatch in Claude Cowork is now retired (12/11)](https://claude.com/changelog/dispatch-is-now-retired)
- [Claude Help Center — Use Claude Cowork on web, desktop, and mobile](https://support.claude.com/en/articles/15520349-use-claude-cowork-on-web-desktop-and-mobile)
