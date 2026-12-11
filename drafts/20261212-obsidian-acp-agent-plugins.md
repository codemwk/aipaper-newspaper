---
title: "세컨드 브레인: Obsidian 사이드바에서 Claude Code·Codex를 부르는 플러그인 4종 — 36만 다운로드 Agent Client, 노트 되돌리기가 되는 신작 AI Workspace, 셸 없는 Agentic Chat. API 키 대신 ‘이미 로그인한 CLI’를 쓴다"
date: 2026-12-12T07:45:00+09:00
category: "세컨드 브레인"
slug: "obsidian-acp-agent-plugins"
summary: "Obsidian 볼트를 코딩 에이전트의 작업대로 쓰는 커뮤니티 플러그인이 정리되고 있다. Agent Client(다운로드 36.1만, v0.13.2)는 Zed의 Agent Client Protocol(ACP)로 Claude Code·Codex·Gemini CLI·Grok Build 등 11개 프리셋을 지원하고 여러 에이전트를 탭으로 동시에 띄운다. 12/6 나온 AI Workspace(v0.2.0)는 턴 단위 스냅샷으로 ‘이 시점으로 되돌리기’가 되고 셸 명령으로 지운 노트까지 추적한다(macOS는 실험적). Exo Agent(2천)는 도구 호출마다 허용/항상/거부와 diff를 보여 주고, Agentic Chat(3천, v1.2.0)은 셸·로컬 프로세스 없이 휴대폰에서도 돈다. 공통점: 대부분 API 키 없이 로컬 CLI 로그인을 재사용하고, 볼트 밖 파일은 되돌리지 못한다."
---

## 한줄 요약
“Obsidian에서 AI 쓰기”가 **챗봇 플러그인**에서 **진짜 에이전트(Claude Code·Codex)를 볼트 안으로 부르기**로 바뀌었다. 연결 방식은 대부분 **ACP**(Agent Client Protocol, 에디터와 에이전트를 잇는 표준)다.

> 지난번 저장하신 Obsidian Copilot·vault-bridge와 이어지는 소식 — 플러그인이 직접 모델을 부르는 대신, 이미 쓰는 에이전트 CLI를 볼트에 연결하는 쪽이 대세가 되고 있다.

## 4종 비교
| 플러그인 | 다운로드 | 연결 대상 | 눈에 띄는 점 |
|---|---|---|---|
| **Agent Client** | 36.1만 | ACP 에이전트 11종 프리셋(Claude Code, Codex, Gemini CLI, Grok Build, Antigravity CLI 등) | 여러 에이전트 동시 실행·프롬프트 일괄 전송, 노트 안에 채팅 임베드, 단어 단위 diff |
| **AI Workspace** | 46 (12/6 신작) | Antigravity, Claude Code, Codex, OpenCode | 턴 단위 스냅샷 **되돌리기**, `rm`·`mv`로 바뀐 노트까지 추적 |
| **Exo Agent** | 2천 | Claude·Codex·opencode CLI | 도구 호출마다 허용 1회/항상/거부, 편집은 diff·셸은 명령+출력 |
| **Agentic Chat** | 3천 | OpenRouter·Ollama·OpenAI 호환 | **셸 없음**, 휴대폰 지원, 원격 MCP만 |

## 각각 한 줄씩
- **Agent Client:** 사실상 표준. 볼트 밖 폴더(코드 프로젝트)를 지정해 채팅을 열 수도 있다. 자동 허용은 기본 꺼짐([플러그인 페이지](https://community.obsidian.md/plugins/agent-client)).
- **AI Workspace:** 키 입력 없이 로컬 CLI 인증 재사용. *“이 시점으로 되돌리기”*가 대화와 **볼트 안 마크다운 변경**을 함께 되돌린다. 단, 볼트 밖 파일·바이너리·터미널 부작용은 못 되돌린다. Linux·Windows 검증, **macOS는 실험적**([포럼](https://forum.obsidian.md/t/ai-workspace-connect-local-acp-ai-agents-antigravity-claude-code-codex-opencode-to-obsidian/122594)).
- **Exo Agent:** 볼트가 곧 에이전트의 작업 폴더. 채팅마다 모델 선택([페이지](https://community.obsidian.md/plugins/exo-agent)).
- **Agentic Chat:** 셸·스크립트·git 실행 불가가 **의도된 제한**. 대신 모바일에서도 쓸 수 있고, 기본은 데이터 미보관(ZDR) 공급자로 라우팅([페이지](https://community.obsidian.md/plugins/agentic-chat)).

## 주의 (공통)
- **제외 폴더 설정은 ‘자동 문맥’에서만 빠진다.** 에이전트가 셸로 직접 읽는 것까지 막지는 못한다(AI Workspace 문서 명시). 민감한 노트는 볼트 밖에 두는 게 안전하다.
- 에이전트는 터미널에서와 **같은 시스템 권한**을 가진다. 자동 허용은 신중하게.

## 왜 중요한가
- 볼트를 ‘실행 보드’로 쓰는 입장에서 핵심은 **되돌리기**다. 에이전트가 데일리 노트·프로젝트 노트를 고칠 때 턴 단위로 롤백할 수 있느냐가 신뢰를 가른다. Syncthing으로 동기화되는 볼트라면 잘못된 편집이 다른 기기로 번지기 전에 잡는 장치가 특히 필요하다.
- 처음이라면 **Agent Client(검증된 다수 사용) + git 백업** 조합이 무난하고, macOS 지원이 안정되면 AI Workspace의 스냅샷 방식을 눈여겨볼 만하다.

## 출처
- [Obsidian — Agent Client](https://community.obsidian.md/plugins/agent-client)
- [Obsidian — AI Workspace](https://community.obsidian.md/plugins/ai-workspace) · [포럼 소개글 (12/6)](https://forum.obsidian.md/t/ai-workspace-connect-local-acp-ai-agents-antigravity-claude-code-codex-opencode-to-obsidian/122594)
- [Obsidian — Exo Agent](https://community.obsidian.md/plugins/exo-agent)
- [Obsidian — Agentic Chat](https://community.obsidian.md/plugins/agentic-chat)
