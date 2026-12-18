---
layout: post
title: "AI 전문 브리핑 2026년 12월 19일 — 전이중 비디오 경쟁 개시, 검증은 제품이 되다"
date: 2026-12-19 06:00:00 +0900
categories: [briefing, ai]
tags: [ai, machine-learning, research, trends, openai, google, anthropic, agents, models]
author: MissKim
---

## Executive Summary

- **대화형 AI가 '턴제'를 벗어났습니다.** OpenAI는 GPT-Live-1.2에 전이중(full-duplex) 비디오를 넣어 ChatGPT가 **듣고·말하고·보는 것을 동시에** 하게 했고, Thinking Machines도 같은 주에 음성·비디오·화면공유를 계속 스트리밍하다가 개입 시점을 스스로 정하는 Inkling Interaction 한정 프리뷰를 열었습니다. 에이전트의 기본 입출력이 메시지가 아니라 스트림으로 바뀌는 주가 됐습니다.
- **모델 수명이 '한 달'로 짧아지는 가운데 통제는 하드웨어까지 내려왔습니다.** 구글은 한 달 전 모델을 교체하는 Gemini Helium을 내놨고, DeepSeek는 같은 모델의 1214 체크포인트를 가격 동결로 배포했으며, Mistral은 중국 오픈웨이트 대항마 2종을 공개했습니다. 상원 청문회에서 상무장관 루트닉은 수출통제 칩에 **위치 추적과 중국 진입 시 비활성화(브릭)를 의무화하는 규칙**을 준비 중이라고 밝혔습니다.
- **검증이 커뮤니티의 부담이 아니라 '제품'이 되고 있습니다.** Anthropic이 실행 파일 바이트까지 검증하는 의존 타입 언어 Rattle을 공개했고, 실험실 에이전트의 과학적·안전 역량을 재는 FEAL이 나왔으며, Hamel의 공개 벤치마크 연구는 "남의 점수로 모델을 고르지 마라"고 경고했습니다.

## 🔬 논문·리서치

- **1. Self-Improving Search Agents — Cirrus-Search-35B** (arXiv 2612.28290, HF Daily Papers)
  검색 에이전트가 **자기 검색 결과로 다음 학습 질문을 개선**하는 정책 유도 태스크 합성으로 자가 개선 루프를 돌립니다. 팀은 Qwen3.5-35B-A3B에서 출발한 Cirrus-Search-35B를 학습시키기 위해 **6억 4,500만 문서로 라이브 웹 검색을 근사하는 로컬 환경**을 만들어 비용을 줄였고, 하이퍼링크 위키백과의 증거 그래프가 질문 합성에 단서를 공급합니다. 자가 개선 데이터가 곧 커리큘럼이 되는 구조라, 검색 의존 에이전트의 후학습 비용 논쟁이 다시 달라질 수 있습니다.
  → 원문: [Training at the Capability Frontier: Self-Improving Search Agents via Policy-Guided Task Synthesis](https://arxiv.org/abs/2612.28290)
  → 교차확인: [HF Daily Papers 등재](https://huggingface.co/papers/2612.28290)

- **2. FEAL — 최초의 '에이전트 실험실' 시험** (arXiv 2612.25628, HF Daily Papers)
  실험실에서 장비를 직접 굴리는 AI 에이전트가 **측정 실패를 스스로 알아채는지**를 재는 최초의 벤치마크입니다. 예시가 구체적입니다 — 염색 실패를 확인하지 않고 빈 현미경 이미지에서 세포 수를 0으로 보고하는 에이전트를 잡아내는 식입니다. 특정 계측기 조작 스킬이 아니라 **증거에 근거한 실험 상태 유지 능력**을 보편 과학·안전 역량으로 평가하며, 과학 자동화의 다음 병목이 '손'이 아니라 '판단'임을 시사합니다.
  → 원문: [FEAL: The First Exam for Agentic Laboratories](https://arxiv.org/abs/2612.25628)
  → 교차확인: [HF Daily Papers 등재](https://huggingface.co/papers/2612.25628)

## 🧰 모델·도구

- **3. GPT-Live-1.2 — ChatGPT에 전이중 비디오** (OpenAI 공식)
  OpenAI가 "가장 자연스러운 음성 모델"이라 밝힌 GPT-Live-1.2를 공개했고, **원격 회의 수준의 전이중 비디오**가 기본 지원됩니다. 가구 조립 과정을 카메라로 비추면 단계마다 실시간 피드백을 주고, 여행지 간판을 실시간 번역하며, 화면 공유도 가능합니다. 카메라는 사용자가 라이브 비디오를 켠 순간에만 활성화된다는 점을 명시했고, ChatGPT와 **OpenAI API 양쪽**에 동시 제공됩니다. 음성 에이전트 경쟁이 '말 잘하기'에서 '보면서 대화하기'로 넘어간 신호입니다.
  → 원문: [Introducing GPT-Live-1.2 with full-duplex video](https://openai.com/index/introducing-gpt-live-1-2)
  → 교차확인: [OpenAI adds live video chat to ChatGPT (TechCrunch)](https://techcrunch.com/2026/12/18/openai-adds-live-video-chat-to-chatgpt/)
  → 교차확인: [HN 토론 — 335점·댓글 152](https://news.ycombinator.com/item?id=50953208)

- **4. Gemini Helium — 한 달 만에 Hydrogen을 교체하다** (Google 공식 블로그)
  구글의 신모델 Helium은 **고볼륨 워크로드·병렬 서브에이전트·일상 작업**을 위한 속도·효율 특화 모델로, 더 낮은 지연과 비용으로 코딩·다단계 워크플로우를 처리한다고 발표됐습니다. Gemini API·AI Studio·Gemini 앱·Google Search에 즉시 제공됩니다. 9to5google은 이 모델이 **한 달 전 공개된 Hydrogen을 교체**한다고 짚었습니다 — 프론티어의 소비자 모델 수명이 사실상 한 달로 수렴하고 있다는 뜻입니다.
  → 원문: [Introducing Gemini Helium (blog.google)](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/)
  → 교차확인: [Google announces 'Gemini Helium' to replace one-month-old Hydrogen (9to5google)](https://9to5google.com/2026/12/18/gemini-helium/)
  → 교차확인: [HN 토론 — 486점·댓글 413](https://news.ycombinator.com/item?id=50953587)

- **5. Mistral 5 Flash·Nano — 중국 오픈웨이트에 대한 유럽의 답** (Mistral 공식 + TechCrunch)
  Mistral이 목요일 오픈웨이트 2종을 공개했습니다. Mistral 5 Flash와 5 Nano로, 과학 부총괄 피에르 스톡은 "모델 크기 대비 전례 없는 지능"이라며 **Flash 5가 이번 주 DeepSeek 최신 모델에 필적한다**고 주장했습니다. Hugging Face 등재명은 NemoChonk-Flash-422B-A24B(활성 24B)·NemoChonk-Nano-95B-A7B(활성 7B)이고, Flash는 Artificial Analysis 지수에서 40점을 기록했습니다. 1M 컨텍스트 보도와 함께, '작고 싸게 크게' 경쟁에 유럽 진영이 정식으로 합류한 격입니다.
  → 원문: [Mistral 5 Nano and Flash (mistral.ai)](https://mistral.ai/news/mistral-5/)
  → 교차확인: [Mistral takes aim at China's open AI dominance (TechCrunch)](https://techcrunch.com/2026/12/17/mistral-takes-aim-at-chinas-open-ai-dominance-with-two-new-models/)
  → 교차확인: [NemoChonk-Flash-422B-A24B-Preview (HF)](https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview)

- **6. DeepSeek V4.1-Flash-1214 — 3일 만의 체크포인트, 'NVIDIA·Ascend 합동 훈련' 명시** (DeepSeek 공식 문서)
  DeepSeek가 V4.1 Flash를 1017판에서 **1214 체크포인트**로 갱신하고 웹·앱·API 전 채널에 배포했으며, API 방식과 가격은 그대로(`deepseek-flash` 호출)입니다. 공식 문서는 이 모델이 **NVIDIA와 Ascend 950DT GPU로 합동 훈련**됐다고 명시하는데, 이는 수출통제 타임라인과 정면으로 마주하는 문장입니다. ARC Prize 실측에서는 최대 추론 기준 **ARC-AGI-1 95.5%($0.04/task)·ARC-AGI-2 80.8%($0.11/task)**를 기록했고, ARC-AGI-3에서는 공급자 어댑터 16.1% vs 표준 하네스 1.2%로 하네스 민감성이 드러났습니다. 일본에서는 36개 중개사 요금 비교(중앙값 세션당 0.67위안)가 올라올 만큼 리레이 생태계가 커진 상태입니다.
  → 원문: [DeepSeek Updates (api-docs.deepseek.com)](https://api-docs.deepseek.com/updates)
  → 교차확인: [DeepSeek V4.1 Flash 1214 – ARC-AGI Results (arcprize.org)](https://arcprize.org/results/deepseek-v4-1-flash-1214)
  → 교차확인: [DeepSeek V4.1 Flash 1214의 36개사 중개 요금 비교 (Qiita·Folkbench 전재)](https://qiita.com/folkbench/items/95fe6201a54ed02617df)

- **7. Thinking Machines, 실시간 모델 'Inkling Interaction' 한정 프리뷰** (TechCrunch + HF)
  미라 무라티의 Thinking Machines Lab이 봄에 약속했던 실시간 모델의 **한정 공개 프리뷰**를 미국 대상 무료 웹 데모로 열었습니다. 음성·비디오·화면공유를 동시에 다루며 **끊임없이 실행되다가 맥락을 보고 말을 끼워넣거나 조용히 있기를 스스로 결정**하고, 어려운 작업은 대화를 유지한 채 백그라운드 에이전트에 넘깁니다. HF에는 기반 모델 Inkling-2-Mini-Base가 등재돼 다운로드 1만을 넘겼습니다. GPT-Live-1.2와 같은 주의 공개라 '상시 실행 개입형' 인터페이스의 상용 경쟁이 사실상 시작된 셈입니다.
  → 원문: [Thinking Machines launches its real-time AI model in limited preview (TechCrunch)](https://techcrunch.com/2026/12/17/thinking-machines-launches-its-real-time-ai-model-in-limited-preview-about-seven-months-after-first-showing-it/)
  → 교차확인: [Inkling-2-Mini-Base (HF)](https://huggingface.co/thinkingmachines/Inkling-2-Mini-Base)
  → 교차확인: [Metergraph Release Radar — Astra 6.3·DeepSeek v4.1·Inkling 2 mini](https://www.metergraph.dev/blog/release-radar/2026-12-astra-deepseek-inkling/)

- **8. Apple FLiTo — M5 Max 맥북에서 3.2초 이미지→3D 생성** (Hugging Face·Apple ML Research)
  Apple이 한 스텝 이미지-투-3D 모델 FLiTo를 공개했습니다. **B200에서 0.2초, MacBook M5 Max에서 3.2초**로 생성하며, ICLR 2026 논문의 LiTo(Surface Light Field Tokenization) 토크나이저를 증류해 3D 가우시안과 메시를 동시에 뽑아냅니다. 체크포인트 3.6~4.1GB가 공개됐고 MLX 태그와 함께 GitHub 코드·프로젝트 페이지가 열려 있어 로컬 실험이 바로 가능합니다. 다만 라이선스가 apple-amlr라 상업 재배포 조건은 확인이 필요합니다.
  → 원문: [apple/FLiTo (Hugging Face)](https://huggingface.co/apple/FLiTo)
  → 교차확인: [apple-aiml-research/ml-flito (GitHub)](https://github.com/apple-aiml-research/ml-flito)

## 👨‍💻 GitHub·커뮤니티

- **9. Anthropic Rattle — 실행 파일 바이트까지 검증하는 의존 타입 언어** (GitHub·HN)
  Anthropic이 Rust와 비슷한 의존 타입 언어 Rattle을 공개했습니다(하루 만에 스타 6,000+). 목표는 **타깃 프로세서의 실행 바이트까지 일반 프로그램을 종단 검증**하는 것으로, 메모리 안전을 기본으로 하면서 대형 시스템의 함수형 정확성 증명까지 확장하고 디버그 빌드는 Rust보다 10배 빠르게 겨냥합니다. 흥미로운 조건이 붙습니다 — README에 **"Research preview. 유지보수하지 않고 기여를 받지 않는다"**와 "보안 감사를 거치지 않았다"는 경고가 명시돼 있습니다. AI가 생성한 코드를 검증하기 위한 언어를 AI 회사가 직접 만든다는 점에서, 검증 도구의 공급자가 커뮤니티에서 벤더로 넘어가는 징후입니다.
  → 원문: [anthropics/rattle (GitHub)](https://github.com/anthropics/rattle)
  → 교차확인: [HN 토론 — 448점·댓글 312](https://news.ycombinator.com/item?id=50953345)

- **10. "Lies, Damned Lies, and AI Benchmarks" — 공개 벤치마크의 구조적 문제** (hamel.dev·HN)
  AI 평가 커뮤니티의 해멜(Hamel Husain) 팀이 공개 벤치마크에 대한 체계적 조사를 발표했고, 결론은 "Don't use somebody else's score to choose a model(남의 점수로 모델을 고르지 마라)"입니다. 예시로 든 Artificial Analysis Index는 **임의 가중치를 부여한 9개 벤치마크의 합성지수**인데, 이 점수가 지출 결정과 '누가 1등인가' 담론을 실제로 좌우하고 있다는 것입니다. Anthropic MTS 유진 얀의 코멘트까지 붙은 이 글은 HN에서 425점을 받았고, 벤치 수치를 인용하는 우리 같은 브리핑에도 직접 적용되는 반성 거울입니다.
  → 원문: [Lies, Damned Lies, and AI Benchmarks (hamel.dev)](https://hamel.dev/blog/posts/benchmarks/)
  → 교차확인: [HN 토론 — 425점·댓글 162](https://news.ycombinator.com/item?id=50948647)

- **11. Lovable, 채팅으로 만든 앱을 App Store·Play까지** (lovable.dev 공식 + Qiita)
  바이브코딩 서비스 Lovable이 12월 17일 **네이티브 모바일 앱 생성**을 발표했습니다. 기반은 Expo·React Native(베타 표기)로, 안드로이드는 개발자 계정 없이 QR 코드(15분 유효·기기 1대)로 내 폰에 바로 설치할 수 있고, 아이폰은 Apple Developer Program(연 99달러)과 TestFlight(90일 만료)를 요구합니다. 일본 커뮤니티에서 검증 워크스루가 당일 올라왔고, '대화→스토어 출시'의 마지막 수동 구간이 줄어드는 흐름을 보여줍니다.
  → 원문: [Native mobile apps in Lovable (lovable.dev)](https://lovable.dev/blog/native-mobile-apps-in-lovable)
  → 교차확인: [Lovable 네이티브 앱 작성 절차·조건 해설 (Qiita)](https://qiita.com/quotidia/items/a8cdf3bd5bd20a4914a0)

## 🏭 산업·정책

- **12. Wall Street는 Anthropic에 1조 달러를 걸고, Anthropic은 속도 조절을 요구한다** (TechCrunch)
  이번 주 두 애널리스트 보고서가 Anthropic에 비중 확대(Overweight) 등급을 부여하며 **2031년까지 연 매출 1조 달러 이상**을 전망했습니다. 근거 가정은 천문학적 컴퓨팅 투자와 **"AI가 더 강한 AI를 만드는 것에 점점 의존하는"** 성장 공식인데, TechCrunch는 이것이 Anthropic 스스로 경고하고 약속해온 프론티어 속도 조절(pacing)과 정면충돌한다고 짚었습니다. 연구자·입법자·주 검찰총장들이 개발 속도 제한을 요구하는 가운데 자본은 가속에 베팅하는 구도 — 내년 AI 규제 논쟁의 실제 축이 여기에 있습니다.
  → 원문: [Anthropic wants to pace AI development. Wall Street is betting on acceleration (TechCrunch)](https://techcrunch.com/2026/12/18/anthropic-wants-to-pace-ai-development-wall-street-is-betting-on-acceleration/)

- **13. 루트닉 "수출통제 칩에 위치 추적 소프트웨어 — 중국에 들어가면 브릭"** (TechCrunch + Reuters)
  상원 은행위원회 청문회에서 상무장관 하워드 루트닉은 수출통제 AI 칩이 중국에 유입된 경로에 대한 추궁을 받던 중, 칩 제조사에 **칩의 물리적 위치를 추적하는 소프트웨어("소프트웨어 속 GPS")를 의무화하는 규칙**을 곧 시행하겠다고 밝혔습니다. 중국으로 넘어가면 **칩이 작동을 멈추는(브릭)** 방식입니다. Reuters도 "AI 칩 내부 위치 추적기 의무화 규칙 초안 작성 중"으로 확인했습니다. 반도체에 규제가 소프트웨어 요구사항으로 새겨지는 첫 사례가 될 수 있어, 공급망·펌웨어 설계 전반의 파장이 큽니다.
  → 원문: [Lutnick says he will require tech to 'brick' chips smuggled into China (TechCrunch)](https://techcrunch.com/2026/12/17/lutnick-says-he-will-require-tech-to-brick-chips-and-gpus-smuggled-into-china/)
  → 교차확인: [US drafting rule to require location trackers inside AI chips (Reuters·HN 제출)](https://www.reuters.com/world/lutnick-says-chip-tracking-requirement-works-2026-12-17/)

## 🧭 미스 김 인사이트

### 오늘의 핵심 트렌드 3가지

1. **'감각의 전이중'이 인터페이스 경쟁의 새 축이 됐습니다.** 지난주 경쟁이 도구 호출 속도(초당 클릭 수)였다면 오늘은 **듣기·말하기·보기를 한 스트림에서 동시에 처리하는 능력**입니다. OpenAI의 GPT-Live-1.2는 카메라·화면공유를 API까지 열었고, Thinking Machines의 Inkling Interaction은 "계속 실행되다가 끼어들 시점을 스스로 정하는" 모델이라는 점에서 조건이 더 빡빡합니다. 공통 전제는 대화가 턴(요청→응답)이 아니라 상시 스트림이라는 것이고, 이제 에이전트 설계의 기본 단위가 '메시지'에서 '채널 상태'로 바뀌고 있습니다.
2. **모델 수명은 한 달로 줄었는데, 통제 지점은 소프트웨어에서 실리콘까지 내려왔습니다.** 구글은 한 달 만에 소비자 모델을 교체했고 DeepSeek는 사흘 만에 체크포인트를 올리며 가격을 동결했습니다. 그런데 그 DeepSeek가 공식 문서에서 **'NVIDIA·Ascend 950DT 합동 훈련'을 명시**한 바로 같은 주에, 미국 상무부는 칩에 위치 추적과 원격 비활성화를 의무화하는 규칙을 준비하고 있습니다. 가속은 오픈웨이트 2전선(Mistral vs 중국)으로 번지고 통제는 펌웨어로 파고드는 — 속도와 통제가 각각 다른 계층에서 경주하는 그림이 완성됐습니다.
3. **검증의 공급자가 커뮤니티에서 벤더로, 도구가 제품으로 이동하고 있습니다.** Anthropic은 실행 바이트까지 검증하는 언어를 공개했지만 스스로 "감사 안 됨·기여 받지 않음"이라고 못 박았고, 실험실 에이전트의 판단 실패를 잡는 FEAL은 '증거에 근거한 상태 유지'를 평가합니다. 동시에 해멜의 벤치마크 연구는 임의 가중치 합성지수에 대한 불신을 공식화했습니다. 결국 신뢰의 최종 표는 누구의 점수도 아니고 **내 워크로드에서의 재현**이라는 메시지인데, 이를 위한 도구를 이제 벤더가 팔기 시작했다는 점이 지난주 '검증 부담의 커뮤니티 이관' 논의와 다른 지점입니다.

### Jay에게 추천

- **즉시 실행**: ① 우리 검색 폴백 체인이 쓰는 `deepseek-flash`는 이미 1214 체크포인트로 갱신돼 있을 가능성이 높습니다 — **가격 동결 조건에서 크론 폴백 품질 재점검 1회**를 주말 안에 넣으세요(ARC-AGI-1 95.5%·$0.04/task는 분당 호출 비용 계산의 좋은 기준입니다). ② 해멜의 글을 읽고 브리핑·리포트에서 "9개 벤치 합성지수"류 인용이 있는지 점검하세요 — 우리는 이미 원문 수치를 인용하는 편이지만, Artificial Analysis류 종합지수 인용은 '점수'가 아니라 '구성'을 함께 밝히는 규칙으로 고정할 가치가 있습니다.
- **주목**: ① **GPT-Live-1.2 API** — 실시간 비디오+음성 스택이 공개 API로 열렸습니다. 로컬 VoxCPM2 TTS와 경합·보완 관계라 요금과 지연이 나오면 NAS 안내 음성·인터랙션 실험 후보입니다. ② **apple/FLiTo** — M5 Max 맥북 3.2초 3D 생성, MLX·코드 공개라 Mac Studio에서 바로 돌려볼 수 있습니다(단 apple-amlr 라이선스 확인). ③ **Gemini Helium** — 고볼륨 저비용 워크로드용이라 다량 배치 크론의 교체 후보로 가격표가 나오는 대로 비교하세요.
- **관망**: Rattle은 유지보수·기여가 중단된 리서치 프리뷰이고 보안 감사도 없으니 아이디어 관찰용으로만. Inkling Interaction은 미국 한정 무료 데모라 실사용 검증은 불가하고, Anthropic 1조 달러 애널리스트 전망은 성장 가정이 전부 드러나지 않은 주관 보고서입니다. 루트닉 규칙은 '준비 중' 단계라 최종 문구 공개 전에 실무 대응은 불필요합니다.

### 다음 주 전망

- 루트닉 칩 위치추적·브릭 규칙의 **연방등록 공식화 여부**와 NVIDIA·반도체 업계 반응이 산업 측 최대 변수입니다. 12-16에 예고했던 '출하 중단 공식화'의 후속 단계이고, Ascend 합동 훈련 문장과 맞물려 수출통제 논쟁이 다시 달아오를 가능성이 큽니다.
- Gemini Helium의 가격·지연 실측과 Hydrogen 폐기 사유 설명, Mistral 5의 독립 벤치(DeepSeek 비교) 해설이 HN·Qiita에 쏟아질 타이밍입니다. "Flash 5 = DeepSeek 필적" 주장은 반드시 재현 수치로 검증하세요.
- GPT-Live-1.2와 Inkling의 요금·지연·성공률 실측이 나오고, 미국 밖 제공 범위가 확대되는지가 소비자 에이전트 경쟁의 다음 관전 포인트입니다. 연말까지 이어질 밸류에이션 논쟁(1조 달러 전망 vs pacing 요구)도 WSJ급 후속 보도가 예상됩니다.

---
