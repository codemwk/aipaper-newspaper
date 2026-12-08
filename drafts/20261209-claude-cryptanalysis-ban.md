---
title: "AI 모델: Anthropic, Claude로 ‘암호 깨는 새 방법’ 연구 금지 — AI가 타원곡선 암호(ECC)의 약점을 찾았다는 보도 직후. 일반 암호화 구현·버그 수정은 그대로, 영향은 Opus 세션의 0.006% 미만"
date: 2026-12-09T07:30:00+09:00
category: "AI 모델"
slug: "claude-cryptanalysis-ban"
summary: "Anthropic이 12/8 이용정책을 바꿔, 널리 쓰이는 암호를 깨는 새롭거나 개선된 방법을 개발하거나 그 안전성이 기대는 수학 문제를 푸는 데 Claude를 쓰지 못하게 했다. 안전장치는 Opus 5.5·Fable 5.2·Mythos 5.2에 적용, 사이버 검증 프로그램 고객도 예외 없다. 앱에 암호화를 넣거나 암호 코드의 버그를 고치는 일은 허용. 같은 날 뉴욕타임스는 Anthropic(10월)과 OpenAI(11월) 모델이 ‘약한 버전’의 ECC에 대한 심각한 수학적 공격을 찾았다고 보도했다. 어떤 곡선인지·얼마나 심각한지는 공개되지 않았다."
---

## 한줄 요약
AI의 수학 실력이 **실제 암호 체계의 약점을 찾을 수준**에 왔다는 보도가 나오자, Anthropic이 먼저 문을 닫았다. 비트코인·은행·웹 보안이 기대는 타원곡선 암호(ECC)가 이야기의 중심이다([Claude 변경 로그, 12/8](https://claude.com/changelog/cyber-safeguards-cryptanalysis)).

## 무엇이 금지되나
- **금지:** 널리 쓰이는 암호를 깨는 **새롭거나 개선된 방법** 개발, 또는 그 안전성이 기대는 **수학 문제 풀이**. 오늘의 표준 알고리즘, 그 **양자내성(포스트 양자) 후속 표준**, 보안 통신 프로토콜 설계에 대한 공격 연구가 대상.
- **적용:** Claude Opus 5.5·Fable 5.2·Mythos 5.2. 모든 고객, **사이버 검증 프로그램(Cyber Verification Program) 참가자 포함.** 차단된 요청은 곧 ‘cryptanalysis’ 범주로 표시.
- **허용:** 앱에 암호화 넣기, 비암호 양자 알고리즘 개발, 암호 코드의 버그 찾기·수정(낡은 암호 스위트, 약한 난수 시드 교체 등).
- **부작용 인정:** 새 암호 설계나 정수론·계산 복잡도 이론처럼 겹치는 수학 연구도 막힐 수 있다고 회사가 직접 밝혔다. Opus 세션의 **0.006% 미만**이 영향받을 것으로 추정. 오탐은 Claude Code의 `/feedback`으로 신고.

## 배경: 무엇이 발견됐나
- 뉴욕타임스(익명 소식통 인용): Anthropic 모델이 **10월**, OpenAI가 **11월** 대부분 재현한 ‘ECC에 대한 심각한 수학적 공격’. 소식통 일부는 이론에 그치지 않고 **양자컴퓨터도 필요 없다**고 했고, 한 명은 **약한 버전의 ECC에만** 해당하는 것 같다고 했다. 심각도는 확인 못 했다고 NYT는 적었다([Decrypt, 12/8](https://decrypt.co/384794/anthropic-openai-found-flaw-in-weaker-version-of-elliptic-curve-cryptography-report)).
- 두 회사의 12/5 공동 성명: “인터넷을 보호하는 일부 암호”의 약점을 찾았지만 **NIST 양자내성 표준에는 영향이 없고**, 대중에 대한 즉각적 위협은 아니다. 어떤 시스템인지는 밝히지 않았다. RSA-2048은 깨지지 않았다(FT 보도).
- 주변 신호: 이더리움 재단은 BN254 곡선(토네이도 캐시 등 프라이버시 도구 사용)을 “고전적 공격에도 안전하지 않은 것으로 취급하라”고 경고했고, 구글 크롬은 2027년 3월 15일부터 P-256 키를 쓰는 인증기관 키를 신뢰하지 않겠다고 밝혔다(Decrypt 정리). 비트코인·이더리움 서명은 secp256k1 곡선을 쓰는데, 영향 여부는 공개되지 않았다.
- 미 NSA는 AI 기업들에 암호 연구를 NSA와 긴밀히 협력하는 소규모 팀으로 제한해달라고 요청했지만, 구속력 있는 권한은 없다고 보는 것으로 전해졌다.

## 왜 중요한가
- **‘AI가 찾은 취약점’이 소프트웨어 버그에서 수학으로 넘어갔다.** 버그는 패치하면 되지만, 수학적 약점은 표준 자체를 바꿔야 한다. 업계가 양자내성 암호로의 전환 일정을 앞당기는 이유다.
- **크립토 투자자 관점:** Decrypt는 지난주 비트코인이 두 자릿수 급락했다고 전했다. 어떤 곡선이 영향받는지 공개되지 않은 ‘정보 공백’ 자체가 변동성 요인이다. 지갑·거래소의 양자내성 서명 도입 발표를 주시할 것.
- **AI 사용자 관점:** 일반적인 개발·보안 작업은 영향이 거의 없다. 다만 ‘AI 회사가 특정 연구 분야를 통째로 막는’ 선례가 생겼다는 점은 기억해둘 만하다 — 앞으로 위험 분야마다 비슷한 정책이 나올 수 있다.

## 출처
- [Anthropic — Updates to our Usage Policy and cyber safeguards for cryptanalysis (12/8)](https://claude.com/changelog/cyber-safeguards-cryptanalysis)
- [Decrypt — NYT 보도 정리 (12/8)](https://decrypt.co/384794/anthropic-openai-found-flaw-in-weaker-version-of-elliptic-curve-cryptography-report)
- [TechCrunch (12/8)](https://techcrunch.com/2026/12/08/anthropic-bans-use-of-claude-to-research-vulnerabilities-in-widely-used-encryption/)
