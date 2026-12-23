---
title: "AI 콘텐츠: Black Forest Labs ‘FLUX Video Upscaler V2’ 출시 — 480p를 원패스 4K로 끌어올리지만, ‘크리에이티브 모드’는 얼굴·로고 변형 주의"
date: 2026-12-24T06:51:00+09:00
category: "AI 콘텐츠"
slug: "flux-video-upscaler-v2-4k"
summary: "Black Forest Labs가 12월 22일 영상 초해상도 모델 ‘FLUX Video Upscaler V2’를 출시했다. 최대 60초 클립을 원패스로 업스케일하며 원본 오디오와 최대 30fps 프레임레이트를 유지하고, 블라인드 테스트에서 Topaz Astra 2를 앞섰다고 밝혔다. 다만 480p→4K(최대 5배)는 새 디테일을 생성하는 Creative 모드에서만 가능해 인물 얼굴·제품·문구가 바뀔 수 있고, 원본 충실 Precise 모드는 최대 3배로 제한된다."
---

## 한줄 요약
지난번 저장하신 **FLUX** 계열의 후속 소식이다. **Black Forest Labs(BFL)**가 12월 22일 V1 이후 4개월 만에 **FLUX Video Upscaler V2**를 공개했다([i-SCOOP, 12/22](https://www.i-scoop.eu/flux-video-upscaler-v2/), [AlphaSignal, 12/22](https://alphasignal.ai/news/black-forest-labs-rebuilds-flux-video-upscaler-v2-to-hit-4k-in-one-pass)). 1분짜리 480p 영상을 한 번에 4K로 끌어올리고 원본 사운드를 유지하며, 블라인드 평가에서 **Topaz Astra 2**를 앞섰다고 밝혔다.

## V1에서 달라진 5가지
- **클립 길이 3배 확대:** 기존 최대 20초(50MB)에서 **최대 60초** 클립까지 단일 처리.
- **배율 상향:** Creative 모드 최대 **5배**(480p→4K 원패스), Precise 모드 최대 **3배**(V1은 둘 다 3배 상한).
- **프레임레이트 보존:** 무조건 24fps로 바꾸던 V1과 달리 **최대 30fps까지 원본 프레임레이트 유지**.
- **처리 속도 2배:** Precise 모드는 V1 대비 최대 2배 빨라져, 20초 4K 클립을 약 **20초** 만에 처리한다.
- **요금 체계 유지:** 메가픽셀-초(megapixel-second)당 과금 구조는 V1과 동일하다.

## 실무자가 반드시 구분해야 할 두 모드
- **Creative 모드(최대 5배):** 저해상도 AI 생성 영상이나 B-roll의 질감을 새로 그려 넣어 480p→4K를 뽑아낸다. 대신 **인물 얼굴, 제품 패키지, 화면 속 글자(lettering)가 미세하게 변형**될 수 있다.
- **Precise 모드(최대 3배):** 원본 디테일을 충실히 유지해야 하는 인터뷰·브랜드 광고·클라이언트 납품 영상에 적합하다.

## 제작 워크플로우에 주는 의미
- AI 영상 생성 모델이 480p~720p 저해상도로 빠르게 초안을 뽑고, 후반에 4K 업스케일러로 마감하는 **2단계 파이프라인**이 사실상 표준이 됐다. BFL의 V2는 속도와 길이 제약(60초)을 크게 풀어냈지만, 상업 영상에서는 ‘얼굴·로고 보존 여부’에 따라 Creative와 Precise를 철저히 분리 운용해야 한다.
