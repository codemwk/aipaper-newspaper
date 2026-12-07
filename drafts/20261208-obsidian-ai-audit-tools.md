---
title: "세컨드 브레인: AI가 내 볼트에 쓴 것을 ‘나중에 감사’하는 Obsidian 플러그인 3종 — 주장마다 근거 강도(Cited), 사람·AI 글 분리 집계(Sediment), 위키 모순·낡은 기술 점검(Pensea)"
date: 2026-12-08T07:25:00+09:00
category: "세컨드 브레인"
slug: "obsidian-ai-audit-tools"
summary: "AI 에이전트가 노트를 쓰고 답하는 시대, 이번 주 Obsidian 플러그인들은 ‘쓰기 전에 막기’에서 ‘쓴 뒤에 점검하기’로 무게를 옮겼다. Cited 1.2.0은 AI 답변의 주장마다 노트를 인용/의역/추론했는지 구분하고 Strong·Moderate·Weak로 표시한다. Sediment 1.5.3은 사람이 쓴 분량과 AI가 쓴 분량을 따로 세고, 에이전트 쓰기를 승인·스냅샷·롤백한다. Pensea 0.2.0은 위키의 고아 페이지·끊긴 링크를 오프라인으로 찾고 AI로 모순·낡은 기술 가능성을 짚는다. Oh My Claudian 2.5.30은 뒤에서 돌던 에이전트 작업을 목록으로 보여주고 멈추게 했다."
---

## 한줄 요약
LLM Wiki처럼 **AI가 쌓는 볼트**는 시간이 지나면 “이건 내가 쓴 건가, AI가 쓴 건가, 근거는 있나”가 흐려진다. 이번 주 도구들은 그 질문에 답한다([Obsidian×AI 데일리, 12/5](https://synon.co.jp/article/news/2026-12-05-obsidian-ai-daily)).

## 3가지 ‘사후 점검’ 도구
| 도구 | 무엇을 점검 | 방식 |
| --- | --- | --- |
| Cited 1.2.0 (12/1경) | AI 답변의 주장별 근거 | 근거를 **인용·의역·추론**으로 구분, 노트에 있으면 Strong, 추론으로 뒷받침되면 Moderate, 못 찾으면 Weak. 내 claude CLI로 로컬 실행 |
| Sediment 1.5.3 (12/2) | AI가 볼트에 쓴 양 | 새 단어 수·기여 점수는 **사람 글만** 집계, AI 쓰기는 별도 ‘지층’으로 표시. 200단어 이상 신규·편집을 ‘대량 반입’으로 사람·AI 같은 기준으로 셈 |
| Pensea 0.2.0 (12/5경) | 위키 페이지 상태 | 고아 페이지·끊긴 링크는 **오프라인** 검출, 채팅 설정 시 AI가 모순·낡은 기술 가능성 지적 |

- **Cited:** “인터뷰·문헌 노트로 일하는 연구자용” — 모든 주장을 Claude가 실제로 읽은 파일·발췌로 추적한다고 설명. 추론으로 뒷받침한 주장은 근거 위치를 강조해 추론의 흐름을 사용자가 직접 확인하게 한다([Cited](https://www.obsidianstats.com/plugins/cited)).
- **Sediment:** 에이전트 쓰기에 MCP 접근, **대기 중 쓰기 승인, 스냅샷, 감사 타임라인, 롤백**. 텔레메트리 없음, 셸 없음, 127.0.0.1 전용. 단, 에이전트가 노트를 덮어쓰면 같은 내용이 중복 집계될 수 있고, 호출·승인 기록이 500건 상한에 닿으면 주간 리뷰에서 경고한다([Sediment](https://www.obsidianstats.com/plugins/sediment)).
- **Pensea:** AI 기능별로 **무엇을 어디로 보내는지** 플러그인 페이지에 적었다(질의는 일치한 페이지의 제목·경로·발췌, 임베딩은 페이지당 최대 800자 등). Ollama·LM Studio 같은 로컬 연결이면 내 기기 안에서 끝난다.

## 덤: 뒤에서 도는 에이전트 보기
- **Oh My Claudian 2.5.30:** Obsidian 안에서 Claude Code·Codex·OpenCode·Grok Build·DeepSeek Harness를 돌리는 플러그인. 입력창에서 **백그라운드 작업을 목록으로 보고 멈출 수** 있고, 제공사가 기록을 남기면 서브에이전트 대화도 열람([Oh My Claudian](https://www.obsidianstats.com/plugins/oh-my-claudian)).

> 지난번 저장하신 claude-mem·enquire-mcp(메모리 신선도)와 이어지는 소식 — 이번엔 ‘무엇이 낡았나’를 넘어 **‘누가 썼고 근거가 있나’**까지 점검한다.

## 왜 중요한가
- 에이전트가 매일 노트를 쓰는 볼트에서 가장 위험한 건 **근거 없는 AI 문장이 사실처럼 굳는 것**. Cited의 Weak 표시와 Sediment의 사람/AI 분리는 그걸 눈에 보이게 한다.
- LLM Wiki를 운영한다면 조합 추천: 쓰기 전 승인(Sediment) → 답변 근거 등급(Cited) → 주간 상태 점검(Pensea식 고아·모순 검사).
- 모두 내려받기 수백~수천 수준의 작은 플러그인이다. 중요한 볼트는 백업 후 시험할 것.

## 출처
- [Obsidian×AI 데일리 (synon, 12/5)](https://synon.co.jp/article/news/2026-12-05-obsidian-ai-daily)
- [Cited — Obsidian Stats](https://www.obsidianstats.com/plugins/cited)
- [Sediment — Obsidian Stats](https://www.obsidianstats.com/plugins/sediment)
- [Oh My Claudian — Obsidian Stats](https://www.obsidianstats.com/plugins/oh-my-claudian)
