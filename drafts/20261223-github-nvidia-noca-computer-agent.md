---
title: "GitHub 트렌드: NVIDIA 오픈소스 컴퓨터 유즈 에이전트 ‘NOCA’ — OpenShell 샌드박스 격리에 OSWorld 88.1%, 주간 급상승 8,400스타"
date: 2026-12-23T06:53:00+09:00
category: "GitHub 트렌드"
slug: "github-nvidia-noca-computer-agent"
summary: "NVIDIA가 Apache 2.0 라이선스로 공개한 오픈소스 컴퓨터 유즈 에이전트 ‘NOCA(NVIDIA Open Computer Agent)’가 12월 16일 v0.0.1 출시 이후 12월 22일 v0.0.2-dev-v1까지 내놓으며 약 8,450스타로 이번 주 GitHub 급상승 저장소에 올랐다. 데스크톱·브라우저·터미널 작업을 NVIDIA OpenShell 샌드박스로 격리된 타깃 머신에서 실행하며, 동반 논문(arXiv:2612.29645) 기준 OSWorld 1.0 88.1%, WebArena-Verified 76.4%를 기록했다."
---

## 한줄 요약
**NVIDIA**가 데스크톱·브라우저·터미널을 통째로 조작하는 오픈소스 에이전트 **NOCA(NVIDIA Open Computer Agent)**를 Apache 2.0으로 풀었다([GitHub NVIDIA/NOCA](https://github.com/NVIDIA/NOCA)). 12월 16일 첫 릴리스(v0.0.1)에 이어 22일 `v0.0.2-dev-v1`을 공개하며 단숨에 8,400스타 이상을 모았다.

## 어떻게 돌아가나 (코드 없이 핵심만)
- **이중 구조:** 에이전트 본체는 **Python(Pydantic AI 기반)**으로 추론·행동을 조율하고, 격리된 가상머신(VM)과 샌드박스 생성·관리는 **Go 기반 CLI**가 맡는다.
- **핵심은 ‘격리(OpenShell)’:** 컴퓨터 유즈 에이전트의 가장 큰 공포는 내 PC에서 파일 삭제나 이상한 명령을 실수로 치는 것이다. NOCA는 처음부터 **NVIDIA OpenShell** 샌드박스 안에서 격리된 타깃 머신만 조작하도록 설계해 보안과 대규모 병렬 평가를 동시에 노렸다.
- **검증 수치:** 12월 17일 공개된 동반 논문([arXiv:2612.29645](http://arxiv.org/abs/2612.29645v1))에서 데스크톱 벤치마크 **OSWorld 1.0 완전 성공 88.1%(부분 성공 90.8%)**, 웹 작업 벤치마크 **WebArena-Verified 76.4%**를 보고했다.

## 왜 주목받나
- 최근 OpenAI Skydive와 그 오픈소스 클론(freefall, opensky 등)이 ‘음성+화면 제어’로 화제를 모으고 있지만, 실제 업무나 자동화 파이프라인에 넣으려면 결국 **재현 가능한 샌드박스·VM 오케스트레이션**이 관건이다.
- NVIDIA가 Apache 2.0으로 프로덕션 친화적인 격리형 컴퓨터 유즈 하네스를 내놓은 것은, 앞으로 오픈 모델과 결합해 기업 내부 GUI 자동화나 QA 테스트 팜을 자체 구축하려는 팀들에게 표준 출발점이 될 가능성이 크다.
