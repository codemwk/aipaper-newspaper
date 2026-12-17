---
title: "GitHub 트렌드: 12/17 일간 1위는 OpenAI ‘plugins’ — Codex 플러그인 예시 65개 모음. 그 안에 ‘상장주식 투자’ 플러그인이 있다: 실적 프리뷰, 롱숏 피치, 90일 촉매 캘린더, 비중 조절·헤지 판단까지. 함께 볼 것: 퍼플렉시티가 공개한 다중 에이전트 리서치 모델 Hydra 1 Flash"
date: 2026-12-18T07:00:00+09:00
category: "GitHub 트렌드"
slug: "github-openai-plugins-hydra"
summary: "GitHub 일간 트렌딩(12/17 기준)에서 openai/plugins가 1위(오늘 +1,238★, 누적 약 1.1만★)였다. Codex 플러그인 예시를 모아 둔 저장소로, plugins/<이름>/ 아래 필수 매니페스트 .codex-plugin/plugin.json과 선택적인 skills/, .mcp.json, agents/, commands/, hooks.json 등이 들어간다. 폴더는 65개이며 figma, notion, build-ios-apps, expo, remotion 등과 함께 public-equity-investing(상장주식 투자)이 있다. 이 플러그인은 실적 프리뷰, 실적 후 심층 분석, 롱숏 피치, 모델 업데이트, 90일 촉매 캘린더, 추가·축소·헤지·청산 판단 같은 워크플로를 스킬로 나눠 두었고, 라이선스는 Proprietary로 표기돼 있다. OpenAI의 이전 skills 저장소는 사용 중단(deprecated) 표시와 함께 이곳을 가리킨다. GitHub는 저장소 라이선스를 감지하지 못했다. 함께 소개: 퍼플렉시티가 12/16 공개한 Hydra 1 Flash — GLM-5.3-Flash 기반 3,210억 MoE를 강화학습으로 사후학습한 웹 리서치 모델, 같은 가중치의 동료 에이전트들이 공유 게시판으로 비동기 협업. 하네스 perplexityai/hydra는 Apache-2.0."
---

## 한줄 요약
요즘 GitHub 트렌딩 상단은 ‘스킬·플러그인 모음’이 차지하고 있다. 12/17 일간 1위 **openai/plugins**를 열어 보니, 코딩·디자인뿐 아니라 **주식 리서치 업무 절차**까지 플러그인으로 정리돼 있었다([GitStock 12/17 일간 트렌딩](https://gitstock.org/trending/2026-12-17)).

## openai/plugins란
- OpenAI가 관리하는 **Codex 플러그인 예시 모음**. 플러그인 하나는 폴더 하나이고, 필수 파일은 `.codex-plugin/plugin.json` 매니페스트다. 여기에 스킬, 앱 설정, MCP 설정, 에이전트, 명령, 훅 등을 선택적으로 붙인다.
- 저장소 안 플러그인 폴더는 **65개**. 눈에 띄는 것: figma(디자인→코드, Code Connect, 디자인 시스템 규칙), notion(기획·리서치·회의·지식 기록), build-ios-apps·build-macos-apps·build-web-apps, expo, remotion, google-slides 등.
- OpenAI의 이전 **skills 저장소는 “deprecated”** 표시와 함께 현재 예시는 plugins 저장소를 보라고 안내한다.
- 주의: GitHub가 저장소 전체 라이선스를 감지하지 못했고, 개별 플러그인 라이선스는 제각각이다(예: figma는 Figma 개발자 약관, public-equity-investing은 Proprietary). 플러그인은 훅·명령·MCP로 코드를 실행하거나 외부 서비스에 접근할 수 있으니 설치 전에 내용을 봐야 한다.

## 트레이딩 관점에서: public-equity-investing 플러그인
| 워크플로 | 결과물(README 설명) |
|---|---|
| 실적 프리뷰 | 기대치 기준선, 핵심 논쟁, 시나리오, 컨퍼런스콜 질문 |
| 실적 후 심층 분석 | 모델·밸류에이션·투자 논리·행동에 대한 영향 |
| 롱숏 피치 | 다른 시각, 촉매 경로, 리스크 통제를 담은 PM용 매매 제안 |
| 모델 업데이트 | 실적·가이던스를 반영한 워크북 또는 변경 기록 |
| 촉매 캘린더 | 90일 촉매 일정(확정/추정 구분), 근거, 모니터링 행동 |
| 리스크·비중 점검 | 추가·축소·헤지·청산 판단 보고서, 트리거, 부족한 근거 |

- 스킬 폴더에는 DCF 모델 작성, 3대 재무제표 모델, 비교기업 밸류에이션, 시나리오·민감도, 투자 논리 추적 등 20여 개가 있다.
- 키워드에 factset, morningstar, lseg, alpaca 같은 데이터·브로커 이름이 들어 있다. 즉 **데이터를 어디서 가져올지 연결하는 전제**가 있는 업무용 템플릿이다.
- README는 모든 핵심 리서치 스킬이 “무엇이 잘못 가격 매겨졌나, 무엇이 이미 반영됐나, 무엇이 논리를 증명하고 무엇이 깨뜨리나, 왜 지금인가”에 답하도록 판단 기준 문서를 불러온다고 적고 있다.

## 함께 볼 것: 퍼플렉시티 Hydra 1 Flash
- 12/16 공개. **GLM-5.3-Flash**를 바탕으로 한 3,210억 파라미터 MoE(토큰당 288개 전문가 중 8개 활성)를, 단일·다중 에이전트 웹 리서치용으로 **강화학습만으로** 사후학습했다.
- 동료 에이전트들은 **같은 가중치**를 쓰고, 웹 검색과 자바스크립트 샌드박스의 코드를 실행하며, **공유 메시지 보드**로 비동기 협업한다. 에이전트끼리 주고받는 메시지에 대한 지도 학습은 없었다고 한다.
- 모델 카드: 추론 강도 high에서 팀 규모를 1→4로 늘리면 WANDR 평균 보상 65.5%→80.6%, 모델링한 지연 97분→69.3분. 학습 규모는 약 2,120억 토큰, GB300 GPU 1,000장으로 약 5일.
- 실행용 Rust 하네스·CLI [perplexityai/hydra](https://github.com/perplexityai/hydra)는 Apache-2.0(작성 시점 76★).

## 왜 중요한가
- ‘에이전트에게 일을 잘 시키는 법’이 **모델이 아니라 절차 파일**로 공유되고 있다. 투자 리서치도 예외가 아니다.
- 자동매매를 하는 입장에선 이런 플러그인을 **주문 엔진이 아니라 리서치·점검 보조**로 보는 게 맞다. 실적 프리뷰나 촉매 캘린더처럼 사람이 검토하는 문서 작업에 쓰기 좋다.

출처: [GitHub — openai/plugins](https://github.com/openai/plugins) · [public-equity-investing README](https://github.com/openai/plugins/tree/main/plugins/public-equity-investing) · [GitStock — 12/17 트렌딩](https://gitstock.org/trending/2026-12-17) · [Hugging Face — Perplexity Hydra 1 Flash](https://huggingface.co/perplexity-ai/hydra-1-flash) · [GitHub — perplexityai/hydra](https://github.com/perplexityai/hydra)
