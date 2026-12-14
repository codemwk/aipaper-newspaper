---
title: "AI 모델: DeepSeek V4.1-Flash-1214 — 오픈 웨이트(MIT) 모델이 맥·윈도 화면을 직접 조작한다. 도구 여러 개를 한 번에 불러 터미널 작업 시간 약 3분의 1 단축. 단, 직접 돌리려면 GPU 서버급"
date: 2026-12-15T07:00:00+09:00
category: "AI 모델"
slug: "deepseek-v4-1-flash-1214-computer-use"
summary: "DeepSeek가 12/14 V4.1-Flash의 중간 업그레이드 ‘1214’를 MIT 라이선스 오픈 웨이트로 공개했다. 핵심은 두 가지 — 여러 도구를 한 번에 부르는 ‘병렬 도구 호출’과, 화면을 읽고 클릭·입력하는 ‘컴퓨터 사용(Computer Use)’. 회사 수치로 Terminal-Bench 4.1이 39.2→61.1, OSWorld V2.1이 74.9→83.3으로 올랐고, 같은 과제 소요 시간은 약 1.45시간→0.97시간으로 줄었다(차트 판독치). API 모델 ID는 그대로 deepseek-flash. 다만 전체 552B MoE라 체크포인트만 약 511GB — 맥 미니에서 직접 돌리는 모델은 아니다."
---

## 한줄 요약
“싸고 빠른 Flash 모델”이 이제 **내 컴퓨터 화면을 직접 만지는 에이전트**가 됐다. 그것도 MIT 라이선스 오픈 웨이트로([The Decoder](https://the-decoder.com/deepseeks-v4-1-flash-1214-update-speeds-up-agents-with-parallel-tool-calls-and-expanded-computer-control/), [MarkTechPost](https://www.marktechpost.com/2026/12/14/deepseek-v4-1-flash-1214-computer-use/)).

## 무엇이 바뀌었나
- **병렬 도구 호출:** 서로 상관없는 도구 호출(파일 읽기 3개, 검색 2개 등)을 **한 번에** 요청한다. 출력 길이는 이전(1017)과 비슷한데 왕복 횟수가 줄어 전체 시간이 짧아진다. Terminal-Bench 4.1 최대 노력 설정에서 약 1.45시간 → 0.97시간(DeepSeek 차트를 MarkTechPost가 읽은 값).
- **컴퓨터 사용:** 앱 창을 보고 어디를 클릭·입력·스크롤할지 정하면, 클라이언트가 실행하고 결과를 돌려준다. 공식 가이드는 **1214 이상만 권장**(1017·V4-Pro는 비권장).
- **지원 환경:** macOS 14 이상, Windows 11 x64(WSL 불가). DeepSeek Harness(DSH), Codex, Claude Code, OpenCode에서 쓸 수 있고, DSH는 **컴퓨터 사용 MCP 서버**도 제공한다.
- **안전 기본값:** DSH는 기본적으로 **앱마다 사용 동의**를 묻는다(`DSH_CUA_CONSENT=elicit`). 무인 실행용 ‘전부 허용’은 따로 켜야 한다. 윈도에서 화면 잠금·UAC 창이 뜨면 에이전트가 멈춘다.

## 숫자(모두 DeepSeek 자체 발표)
| 벤치마크 | 1214 | 이전(1017) | 참고: Claude Opus 5.5 |
|---|---|---|---|
| Terminal-Bench 4.1 | 61.1 | 39.2 | 66.4 |
| OSWorld V2.1(컴퓨터 사용) | 83.3 | 74.9 | 87.2 |
| SWE-sweep | 13.1 | 4.9 | 10.1 |
| THU-ResearchMath(칭화대 비공개) | 65.7 | 42.7 | 81.3 |
- 코딩 에이전트 평가는 **Claude Code를 하네스로** 돌렸다고 밝혔다. The Decoder는 “여전히 서방 최상위 폐쇄 모델엔 못 미치고, 격차를 좁히는 속도도 예전보다 느리다”고 평했다.

## 규모와 가격
- 552B MoE + 196B ‘Engram’ 메모리, 활성 파라미터 8B(입력 처리)·16B(생성), 컨텍스트 100만 토큰. 체크포인트 약 511GB, vLLM 기준 최소 VRAM 614GB(H200 8장 한 노드 수준).
- 웹·앱·API에 바로 적용. 외부 정리 기사들은 **API 가격이 이전과 같다**고 전한다(입력 100만 토큰당 비혼잡 시간 0.15달러 등, [OpenTools](https://opentools.ai/news/deepseek-v4-1-flash-1214-open-weights-computer-use-parallel-tool-calls-api-pricing-guide) 정리).
- 커뮤니티 쪽 반응도 빠르다. ‘DeepSeek Harness를 휴대폰에 넣어 컴퓨터를 원격 조종’하는 오픈소스 dsh-Go가 지난주 GitHub에서 별 약 1.2만 개를 모았다([GitTrend W50](https://gittrend.io/weekly/2026-W50)).

## 왜 중요한가
- 지금까지 ‘컴퓨터 사용’은 폐쇄형 대형 모델의 전유물에 가까웠다. 이제 **싼 API + 오픈 웨이트**로도 같은 카테고리의 기능을 쓸 수 있다. 반복적인 화면 작업(웹 대시보드 확인, 파일 정리)을 값싸게 자동화할 후보가 하나 늘었다.
- 맥 미니에서 쓴다면 현실적인 방법은 **API + DSH(또는 Claude Code 등)** 조합이다. 앱별 동의를 끄지 말고, 거래소·증권사 앱처럼 돈이 걸린 창은 처음부터 허용 목록에서 빼 두는 것이 안전하다.

## 출처
- [VentureBeat — DeepSeek V4.1-Flash-1214 arrives as open weights (12/14)](https://venturebeat.com/technology/deepseek-v4-1-flash-1214-arrives-as-open-weights-under-mit-license-with-autonomous-desktop-control)
- [The Decoder — parallel tool calls and expanded computer control (12/14)](https://the-decoder.com/deepseeks-v4-1-flash-1214-update-speeds-up-agents-with-parallel-tool-calls-and-expanded-computer-control/)
- [MarkTechPost — Adds Computer Use and Parallel Tool Calls (12/14)](https://www.marktechpost.com/2026/12/14/deepseek-v4-1-flash-1214-computer-use/)
- [DeepSeek API Docs — Computer Use](https://api-docs.deepseek.com/guides/computer_use/)
- [Hugging Face — deepseek-ai/DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)
