---
title: "세컨브레인 / PKM: “혼돈 위에 AI를 얹으면 더 큰 혼돈” — 옵시디언 ‘VAULT.md’ 규칙 파일과 AI 위키의 ‘졸업(Graduation)’ 워크플로우"
date: 2026-12-23T06:55:00+09:00
category: "세컨브레인 / PKM"
slug: "obsidian-ai-ready-starter-vault-md"
summary: "옵시디언과 AI 에이전트를 묶어 쓰는 실전 노하우가 12월 19~21일 잇달아 공개됐다. PKM 전문가 Sebastien Dubois는 12월 21일 오픈소스 ‘AI Ready Starter’를 발표하며, AI에게 볼트를 맡기기 전에 규칙 파일(VAULT.md)을 먼저 작성시키고 AI가 만든 리서치 위키 중 검증된 것만 내 노트로 승격하는 ‘졸업(graduation)’ 구조를 제안했다. Zach Chmael의 6폴더 + CLAUDE.md 설계와 obsidian-second-brain v0.23.0도 같은 방향을 가리킨다."
---

## 한줄 요약
지난번 저장하신 **옵시디언(obsidian) · LLM Wiki** 흐름과 바로 맞닿은 실전 설계법이다. PKM 분야 베테랑 Sebastien Dubois가 12월 21일 공개한 무료 오픈소스 킷 **‘AI Ready Starter’**의 핵심 메시지는 단호하다 — **“규칙 없는 볼트에 AI를 붙이면 추측과 혼돈만 증폭된다”**([Sebastien Dubois, 12/21](https://www.dsebastien.net/make-your-obsidian-vault-ai-ready/)).

## 왜 AI가 내 옵시디언을 망치나
- 규칙이 적혀 있지 않은 노트 폴더에 에이전트를 넣고 “새 고객 노트 추가해 줘”, “회의록 정리해 줘”라고 시키면 AI는 매번 **추측**한다.
- 결과적으로 고객 노트가 엉뚱한 폴더에 들어가고, 안 쓰는 상태(status) 값이 생기고, 같은 속성 이름이 세 가지 철자로 쪼개진다. 결국 사람이 뒤치다꺼리하다가 에이전트 연결을 끄게 된다.

## 해결책: VAULT.md(또는 CLAUDE.md) + ‘졸업’ 파이프라인
- **규칙을 먼저 글로 고정:** `AI Ready Starter`는 AI와 인터뷰를 거쳐 내 볼트의 폴더 구조·속성 규약·명명법을 **`VAULT.md`** 한 파일에 먼저 명문화한다. 12월 19일 자신의 실전 세팅을 공개한 Zach Chmael 역시 6개 번호 폴더(Capture·Active·Archive·Output·System·Knowledge)와 **`CLAUDE.md`** 지침 파일로 같은 원칙을 적용했다([Substack, 12/19](https://zchmael.substack.com/p/steal-my-setup-1-the-obsidian-vault)).
- **AI 위키와 내 노트의 분리(‘졸업’):** AI가 출처를 읽어 자동 생성한 LLM 위키 페이지는 내 영구 노트와 섞지 않고 별도 구역에 둔다. 내가 직접 읽고 쓸 만하다고 판단한 내용만 **‘졸업(graduation)’** 절차를 거쳐 내 개인 노트로 승격시킨다.
- 같은 주(12/19) **obsidian-second-brain v0.23.0**도 업데이트돼 Claude Code·Codex 등 여러 에이전트가 마크다운 기반 영속 메모리를 공유하는 흐름을 뒷받침했다([Shadowgraph](https://shadowgraph.io/eugeniughelbur/obsidian-second-brain)).

## 바로 써먹을 포인트
- 옵시디언에 화려한 플러그인을 하나 더 까는 것보다, 오늘 당장 볼트 루트에 **“폴더별 역할, 허용 태그, 절대 건드리지 말아야 할 구역”**을 30줄짜리 마크다운(`VAULT.md` 또는 `CLAUDE.md`)으로 적어 두는 것이 에이전트 품질을 가장 크게 끌어올리는 지름길이다.
