---
title: "Anthropic, 추론 증명 30배 빨라진 ‘FlashProve v0.20’과 AI 코드 수학적 검증 언어 ‘Rattle’ 공개"
date: 2026-12-20T07:03:00+09:00
category: "AI 모델 업데이트"
slug: "anthropic-flashprove-rattle-verified-code"
summary: "Anthropic이 12/17~18 두 가지 형식 검증(formal verification) 연구 프리뷰를 연달아 공개했다. ‘FlashProve v0.20.0’은 AI 모델 추론이 실제 주장한 모델·안전장치로 실행됐는지 암호학적으로 증명하는 처리량을 H100 기준 초당 110토큰에서 3,680토큰으로 30배 끌어올리고 컨텍스트를 256k로 늘렸다. 함께 오픈소스로 푼 ‘Rattle’은 의존 타입(dependent types) 기반으로 AI가 작성한 프로그램이 x86 기계어 수준까지 수학적으로 올바른지 검증하는 새 프로그래밍 언어다(독립 보안 감사를 거치지 않은 연구 프리뷰 단계)."
---

## 한줄 요약
AI가 코드를 점점 더 많이 짜고 금융·보안·인프라에 깊숙이 들어올수록 “이 모델이 진짜 약속한 대로 돌았는가”, “이 AI 코드에 치명적 버그가 없는가”가 병목이 된다. **Anthropic**이 12월 17~18일 이 두 문제를 정면으로 겨냥한 연구 프리뷰 **FlashProve v0.20.0**과 **Rattle**을 공개했다([Anthropic Research](https://www.anthropic.com/research/progress-on-flashprove), [GitHub anthropics/rattle](https://github.com/anthropics/rattle), [Tech Startups, 12/18](https://techstartups.com/2026/12/18/anthropic-releases-rattle-a-new-programming-language-designed-to-mathematically-prove-ai-written-code-is-correct/)).

## 두 프로젝트가 푸는 문제
- **FlashProve v0.20.0 (추론의 암호학적 증명):**
  - 클라우드 AI 공급자가 몰래 더 싼 모델로 바꿔치기하지 않았는지, 합의된 안전장치(safeguard)를 거쳤는지 증명하는 프로토타입이다.
  - 이번 버전에서 증명 처리량이 **H100 기준 초당 110토큰 → 3,680토큰으로 약 30배** 빨라졌고, 지원 컨텍스트도 **256k 토큰**으로 확장됐다. 모델 아키텍처를 외부에 노출하지 않는 은닉(architecture hiding) 기능과, Lean 검증기가 허용하는 것만 통과시키도록 Aeneas로 형식 검증한 Rust 검증기도 붙였다.
- **Rattle (AI 코드를 위한 형식 검증 언어):**
  - 의존 타입(dependent types)을 갖춘 프로그래밍 언어로, AI가 생성한 코드가 소스 레벨을 넘어 **x86 기계어 수준까지 수학적 사양을 만족하는지 증명**하는 것을 목표로 한다.
  - 사람이 손으로 쓰기에는 진입장벽이 높던 형식 검증 코드를, 이제는 코딩 에이전트가 작성하고 컴파일러·증명기가 기계적으로 통과 여부를 판정하는 구도를 노린다.

## 현실적 유의점
Anthropic 스스로 명시했듯 FlashProve와 Rattle 모두 **아직 독립 보안 감사를 거치지 않은 연구 프리뷰**다. 당장 실무 프로덕션에 투입할 도구는 아니지만, “테스트 케이스 몇 개 통과”를 넘어 **“AI가 짠 코드는 수학적 증명과 함께 납품한다”**는 다음 세대 소프트웨어 공학의 방향을 분명히 보여 준다.
