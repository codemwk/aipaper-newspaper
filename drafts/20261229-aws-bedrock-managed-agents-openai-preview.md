---
title: "AI 자동화: AWS ‘Bedrock Managed Agents for OpenAI’ 프리뷰 — Codex 실행 루프는 AWS가 운영하고 도구 실행은 고객 환경에"
date: 2026-12-29T07:02:08+09:00
category: "AI 자동화"
slug: "aws-bedrock-managed-agents-openai-preview"
summary: "AWS가 OpenAI Codex의 에이전트 실행 구조를 Bedrock의 관리형 서비스로 공개했다. 며칠에 걸친 작업의 세션을 유지하며, 실제 명령과 로컬 도구는 고객이 통제하는 환경에서 실행한다."
---

## 한줄 요약
AWS가 12월 29일 02시 08분(KST) **Amazon Bedrock Managed Agents for OpenAI(BMA)** 프리뷰를 발표했다. 에이전트가 모델을 호출하고 도구를 쓰고 결과를 다시 읽는 반복 과정을 AWS가 대신 운영한다([AWS](https://aws.amazon.com/blogs/machine-learning/introducing-amazon-bedrock-managed-agents-for-openai-preview/)).

## 역할 분담
- **AWS:** OpenAI Codex 하네스 실행, 세션 저장, 길어진 대화 압축, 선택적으로 하위 에이전트 병렬 작업을 맡는다. 세션이 유지되므로 며칠 뒤에도 중단한 지점에서 이어갈 수 있다.
- **고객:** 모델, 지침, 스킬, MCP 도구, 실행 환경, IAM 권한을 정한다. 명령과 로컬 도구는 고객이 제공하는 환경에서 실행된다.
- 작업 도중 처음부터 다시 시작하지 않고 새 지시를 내리거나 진행 중인 작업을 취소할 수 있다. 요청은 CloudTrail에 기록할 수 있다.
- AWS는 승인된 구매 주문보다 15% 높게 들어온 청구서를 에이전트가 검토하고, 공급업체가 수정한 뒤 같은 세션에서 다시 확인하는 예를 들었다.

## 비용
일부 AWS 리전에서만 제공된다. 프리뷰 기간에는 BMA 자체 요금이 없고, OpenAI 모델 추론과 에이전트가 사용하는 AWS 자원에 표준 요금이 부과된다.

## 의미
어제 다룬 Google Antigravity Apps가 채팅에서 웹앱을 만들어 배포하는 기능이라면, BMA는 기업이 **반복되는 장기 업무용 에이전트를 기존 클라우드 권한 체계 안에서 운영**하도록 만든 서비스다. 직접 에이전트 서버를 유지하던 팀은 운영 부담을 줄일 수 있지만, 세션 데이터가 AWS에 저장되는 구조와 지원 리전은 도입 전에 확인해야 한다.
