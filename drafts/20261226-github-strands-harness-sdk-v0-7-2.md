---
title: "GitHub 트렌드: strands-agents/harness-sdk v0.7.2 — TypeScript·Python·Rust 멀티언어 에이전트 하네스에 동시성 상한·빈 툴콜 재시도·Ollama 연동 추가"
date: 2026-12-26T06:53:00+09:00
category: "GitHub 트렌드"
slug: "github-strands-harness-sdk-v0-7-2"
summary: "오픈소스 에이전트 하네스 프로젝트 strands-agents/harness-sdk가 12월 24일 harness-cli v0.7.2(TypeScript v1.30.0·Python v1.71.0 병행)를 배포했다. 화려한 데모 기능 대신 실제 프로덕션에서 에이전트가 자주 멈추는 지점인 그래프 동시 실행 상한(max_concurrency), 모델이 빈 툴콜 응답을 돌려줄 때의 자동 재시도 전략, Rust 하네스의 Ollama·LiteLLM 모델 문자열 지원, HTTP 기반 결정 모델(HttpDecisionModel)을 보강한 실무형 릴리스다."
---

## 한줄 요약
멀티언어 오픈소스 에이전트 런타임 **`strands-agents/harness-sdk`**가 **`harness-cli/v0.7.2`**를 공개했다([GitHub Release, 12/24](https://newreleases.io/project/github/strands-agents/harness-sdk/release/harness-cli%2Fv0.7.2)). TypeScript·Python·Rust 3개 언어 SDK에 걸쳐 실무 운영 중 빈번한 에이전트 실패 패턴을 잡는 기능들이 집중 반영됐다.

## 실무에서 바로 체감되는 4가지 보강
- **Python 그래프 동시성 상한(`max_concurrency`):** TypeScript SDK에 있던 동시 실행 제한을 Python 그래프 실행기에도 이식했다. 멀티에이전트 병렬 실행 시 API 레이트 리밋이나 메모리 폭주를 막는 기본 안전장치다.
- **빈 툴콜 응답 자동 재시도(TS·Rust):** LLM이 도구를 호출해야 할 타이밍에 간헐적으로 빈 응답을 반환해 파이프라인 전체가 끊기는 현상을 재시도 전략(retry strategy) 안으로 편입했다.
- **Rust 하네스의 `ollama/`·`litellm/` 지원:** 가벼운 Rust 바이너리 하네스에서도 로컬 Ollama 모델이나 LiteLLM 게이트웨이 뒤의 다양한 모델을 문자열 접두사만으로 바로 갈아 끼울 수 있게 됐다.
- **`HttpDecisionModel` + 신규 모델 반영:** 분기 판단만 담당하는 HTTP 결정 모델 인터페이스를 추가하고, 구글 `gemini-helium` 같은 최신 경량 서브에이전트 모델 정보를 기본 메타데이터에 넣었다.

## 왜 눈여겨볼 만한가
- 2026년 하반기 GitHub 에이전트 생태계의 중심이 ‘새 프레임워크 만들기’에서 **“동시성 제어·빈 응답 복구·로컬/클라우드 라우팅을 언어별로 일관되게 제공하는 하네스 인프라”**로 이동했음을 잘 보여준다.
