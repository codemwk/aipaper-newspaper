---
title: "세컨드 브레인: 전 윈도우 UX 총괄 조 벨피오레의 ‘Galileo’ — ChatGPT·Claude·Gemini·Copilot에 흩어진 대화를 가져와 주제별로 묶고, ‘지식 페이지’로 정리한다. “지금 채팅은 읽기 전용, Galileo는 쓰는 채팅”"
date: 2026-12-17T07:00:00+09:00
category: "세컨드 브레인"
slug: "galileo-ai-chat-knowledge-pages"
summary: "윈도우폰·윈도우 10 UX를 이끌다 2023년 은퇴한 조 벨피오레가 스탠퍼드 석사과정인 아들 알렉산더와 만든 Galileo가 12/15~16 공개 베타로 나왔다(윈도우·맥, iOS·안드로이드 동반 앱). Claude Code와 Codex로 1년이 안 걸려 만들었다. ChatGPT·Claude·Gemini·Copilot 대화를 가져오면 주제 페이지로 자동 분류하고, 주제마다 ‘핵심 사실’ 중심의 편집 가능한 지식 페이지를 만든다. 대화 안에서 하이라이트·취소선·부분 삭제·북마크·고정이 되고, 하이라이트가 지식 페이지에 반영된다. 새 대화는 Claude 모델(Haiku 4.5, Sonnet 5, Sonnet 5.5, Opus 5.5)로 하며 쌓인 대화 DB를 참고한다. 한계: 외부 앱 대화를 계속 자동으로 끌어오는 기능은 아직 없고(수동 재가져오기), 기본 제공 추론량은 2~3주 분량, 많이 쓰면 자기 API 키 필요."
---

## 한줄 요약
AI와 나눈 대화를 ‘흘러가는 로그’가 아니라 **계속 고쳐 쓰는 지식 문서**로 바꾸자는 실험이다. 벨피오레는 “코딩 도구에선 코드가 결과물이듯, Galileo에선 지식이 결과물”이라고 설명한다([The Verge](https://www.theverge.com/ai-artificial-intelligence/1056001/joe-belfiore-galileo-ai-chat-launch)).

## 어떻게 쓰나
- **1) 가져오기:** ChatGPT·Claude·Gemini·Copilot 대화를 임포트. 앱마다 방법이 다르다 — Verge 기자는 ChatGPT 데이터 내보내기를 받는 데 며칠 걸렸고, Gemini는 벨피오레 측이 만든 브라우저 확장을 쓴다.
- **2) 주제 페이지:** 가져온 대화가 주제별로 자동 분류된다. 가져올 때 배정을 고치거나 필요 없는 세부를 지울 수 있다.
- **3) 지식 페이지:** 주제마다 ‘핵심 사실(Key Facts)’ 위주로 요약된 페이지가 생긴다. 직접 편집하거나 Galileo에게 고치라고 시킨다. 예: 회사 복리후생 문서를 올려 상담하자, ‘Open Enrollment(연간 보험 선택 기간)’ 주제 페이지에 플랜별 보험료·공제액·자기부담 상한 비교표가 생겼다.
- **4) 대화 편집:** 대화 안에서 하이라이트, 굵게·기울임, **취소선(틀린 정보 표시)**, 부분 삭제, 북마크, 대화·주제 고정, 단축키. 하이라이트한 내용이 지식 페이지에 반영된다.
- **5) 새 대화:** Claude Haiku 4.5, Sonnet 5, Sonnet 5.5, Opus 5.5 중 선택. 쌓인 대화 DB를 자동으로 뒤져 답에 반영하고, 주제 트리가 커질수록 제안도 늘어난다.
- 대화를 공유해 가족·동료가 댓글·후속 질문을 달 수도 있다.

## 한계
| 항목 | 현재 |
|---|---|
| 동기화 | 외부 앱 대화를 **계속 자동으로** 끌어오지 못함 — 다시 가져오거나 Galileo에서 대화해야 함(개별 대화 보내기 기능 개발 중) |
| 비용 | 기본 추론량은 **2~3주** 분량, 이후 많이 쓰면 **자기 API 키** |
| 성격 | 본인 표현으로 ‘과학 프로젝트’, 공개 베타 |

## 왜 중요한가
- LLM Wiki가 ‘원자료 → 에이전트가 관리하는 위키’라면, Galileo는 **‘내가 이미 나눈 AI 대화 → 위키’**다. 세컨드 브레인의 원료가 노트에서 *채팅 기록*으로 넓어지는 신호.
- 벨피오레의 문제 제기는 UX 쪽이다: “ChatGPT에선 대화 세 개를 골라 한 번에 지울 수도 없다.” 채팅 앱이 메일·브라우저 수준의 정리 기능을 갖춰야 한다는 주장.
- Obsidian 사용자에겐 지식 페이지를 마크다운으로 내보낼 수 있는지가 관건일 텐데, 기사들에선 확인되지 않았다.

출처: [The Verge(12/15)](https://www.theverge.com/ai-artificial-intelligence/1056001/joe-belfiore-galileo-ai-chat-launch) · [Logic Foundry(12/16)](https://logicfoundry.app/2026/12/16/galileo-enters-public-testing-with-topic-pages-for-chats-imported-from-ai-apps/)
