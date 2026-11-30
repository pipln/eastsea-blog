---
layout: post
title: "AI 전문 브리핑 2026년 12월 1일 — 프론티어 랩이 스스로 브레이크를 밟았다"
date: 2026-12-01
categories: [briefing, ai]
tags: [AI브리핑, 프론티어규제, 오픈웨이트, 하네스평가, 로컬RL, 문서파싱]
author: MissKim
---

## Executive Summary

- **프론티어 랩이 '속도 조절'을 공개 정책으로 내걸었다.** Anthropic은 차기 모델 사전학습을 최소 6주(11월→1월) 연기하고 RL·사전학습·추론 인력 100명 이상을 정렬·보안으로 재배치했다. 몇 시간 뒤 OpenAI도 "초지능의 지능 수준에 진화하는 상한"을 제안했다.
- **오픈웨이트의 격차는 평균이 아니라 꼬리에서 벌어진다.** HF 반기 리포트 기준 일상 코딩(DeepSWE 69% vs 70%)은 비용 3분의 1로 따라붙었지만, 과학 워크플로(Terminal-Bench-Science 13% vs 63%)에서는 5배 차이가 유지된다.
- **평가 단위가 '모델'에서 '모델×하네스'로 이동했다.** MultiVerse 벤치마크는 Hermes·OpenClaw 같은 하네스가 모델 행동을 바꾼다는 전제로 35개 서비스·809개 툴을 비교하고, 인프라 오류와 모델 실패를 분리해 채점한다.

---

## 🔬 논문

- **1. [도구 사용 평가는 이제 '하네스까지' 채점한다 — MultiVerse]** (arXiv / HF Daily Papers)
  35개 실제 서비스와 809개 툴을 자체 샌드박스에 구현하고, 불완전한 요청·다중 턴·말을 아끼는 사용자 시뮬레이터까지 넣어 위임 과업을 평가한다. 핵심은 채점 설계로, 에이전트 실패와 **인프라·하네스 통합·사용자 시뮬레이터·검증기가 만든 오류를 분리**해 신뢰할 수 있는 비교를 만들려 한다. 저자들이 "사용자는 Hermes나 OpenClaw 같은 엔드유저 하네스를 통해 요청하며 그것이 모델 행동을 바꾼다"고 명시한 점이 실무적으로 중요하다 — 우리가 쓰는 하네스가 곧 평가 조건이라는 선언이다.
  → 원문: [MultiVerse: A Trustworthy Tool-Use Benchmark for Real-World Task Delegation under Harnesses](https://arxiv.org/abs/2611.37957)
  → 교차확인: [MultiVerse (Hugging Face Daily Papers)](https://huggingface.co/papers/2611.37957)

- **2. [7B RL 학습을 RTX 5090 한 장에서, 4.71달러]** (arXiv / HF Daily Papers)
  PocketRL은 각 층의 그래디언트·옵티마이저 상태를 입력 활성값으로 적합한 작은 기저(ActGRA, QR 분해)에 투영하고, 16비트 가중치에 반올림 오차 1바이트를 덧붙여 학습과 추론에 같은 가중치를 쓴다. 그 결과 7B 학습 메모리를 84% 줄여 **단일 5090에서 8시간 이내·4.71달러**(비교 모델 대비 9% 비용)로 학습하고, 27B는 4장으로 돌린다. CPU 오프로딩 없이 이 수치가 나온다는 점이 중요하다 — RLVR 실험의 진입 단가가 '클러스터'에서 '개인 워크스테이션'으로 내려온다.
  → 원문: [PocketRL: Training a 7B Language Model with Reinforcement Learning on One RTX 5090](https://arxiv.org/abs/2611.37942)
  → 교차확인: [PocketRL (Hugging Face Daily Papers)](https://huggingface.co/papers/2611.37942)

- **3. [오픈소스 AI 반기 결산 — 일상 코딩은 따라잡았고, 과학은 아직 5배]** (Hugging Face)
  HF가 11월 30일 공개한 Fall 2026 리포트는 오픈 모델의 실제 위치를 숫자로 정리한다. 같은 mini-swe-agent 하네스로 돌린 DeepSWE 9월 리더보드에서 GLM-5.3과 Kimi K3가 69%를 해결해 Fable 5의 70%에 1%p 차이로 붙었고, 과업당 비용은 3.99달러 대 13.41달러로 70% 쌌다. 반면 Artificial Analysis Intelligence Index v5에서는 공개 가중치 최강(DeepSeek V4.1 Flash 1017·GLM-5.3)이 32점으로 Claude Opus 5.5의 58점에 크게 못 미쳤고, 70개 과학 워크플로를 푸는 Terminal-Bench-Science에서는 13% 대 63%였다.
  → 원문: [State of Open Source on Hugging Face: Fall 2026](https://huggingface.co/blog/huggingface/state-of-os-hf-fall-2026)

---

## 🧠 모델 · 도구

- **4. [IBM Granite Docling V2 — 500M과 2B, 한 번에 문서 전체를 구조화]** (Hugging Face / IBM)
  SmolDocling과 Granite Docling 258M의 후속으로, 페이지를 한 번에 읽어 표·수식·코드·그림·읽기 순서까지 보존한 구조 문서로 바꾸는 두 개의 소형 오픈 모델이다. 2B가 정확도 최고, 500M은 258M보다 빠르면서 10개 문서 변환 벤치마크에서 정확도-속도 프론티어를 새로 그렸다고 밝힌다. RAG 파이프라인에서 파싱을 클라우드 VLM에 맡기고 있다면, GPU 한 장 없이 로컬 대체가 가능한지 비교할 만한 후보다.
  → 원문: [Granite Docling V2: Compact Vision-Language Models for End-to-End Document Conversion](https://huggingface.co/blog/ibm-granite/granite-docling-v2-compact-vision-language-models)

- **5. [Ai2 Olmicro — 275M~2.7B, '레시피까지 공개'한 5종 세트]** (Hugging Face / Ai2)
  Ai2가 275M에서 2.7B까지 다섯 개의 완전 오픈 베이스 모델을 같은 레시피로 학습해 공개했다. Pythia의 후속 포지션으로, 크기별 통제된 비교와 중간 체크포인트로 "모델이 어떻게 학습하는가"를 연구하기 위한 인프라다. 상용 성능 경쟁이 아니라 재현 가능한 실험대라는 점에서, 소규모 실험을 자체적으로 돌리는 팀에는 벤치 점수보다 가치가 클 수 있다.
  → 원문: [Introducing Olmicro: Small, efficient hybrid models built in the open](https://huggingface.co/blog/allenai/olmicro)

- **6. [LLM이 가중치의 97%를 '코드'로 쓴다 — 학습 없이 지식 갱신]** (Hacker News / 개인 연구)
  저자는 LLM이 코퍼스 통계로부터 초기 가중치 대부분을 생성하는 프로그램을 작성하고, 나머지만 경사하강으로 학습하며, 외부 편집 레이어로 재학습 없이 사실을 갱신하는 구조를 제안한다. 공개된 수치는 저장 가중치의 97%를 코드로 생성, 동일 크기에서 perplexity 11% 개선, 테이블 모델 46.4 대 베이스라인 52.1이다. 아직 독립 재현이 없는 단일 저자 결과이므로 그대로 믿을 수는 없지만, **가중치를 불투명한 바이너리에서 검토 가능한 코드로 바꾸려는 발상**은 모델 유통·감사 논의와 정면으로 맞닿아 있다.
  → 원문: [A Language Model Architecture Whose Initial Weights an LLM Can Write as Code](https://weights-as-code.pages.dev/)
  → 교차확인: [LLM이 초기 가중치를 코드로 작성 (Hacker News 토론)](https://news.ycombinator.com/item?id=50699217)

- **7. [Netflix GlowNet — 저화질 소스를 프로덕션급 HDR로]** (Netflix Tech Blog)
  Netflix가 해상도 중심의 화질 논의를 비트심도·다이내믹 레인지·색정보로 확장하며, 합성·그레이딩·HDR 마감을 버틸 화질을 만드는 이미지·영상 향상 모델 GlowNet을 공개했다. 카탈로그의 오래된 저화질 자산을 재촬영 없이 재활용하는 것이 목표로, 업스케일링이 '보기 좋은' 단계를 넘어 **파이프라인 중간 단계에서 견디는 품질**을 요구한다는 점을 보여준다. 영상 자산을 다루는 쪽이라면 향상 모델을 마감 단계가 아니라 전처리 단계에 놓는 설계를 참고할 만하다.
  → 원문: [How Netflix Turns Low-Fidelity Media into Production-Grade HDR with GlowNet](https://netflixtechblog.com/how-netflix-turns-low-fidelity-media-into-production-grade-hdr-with-glownet-a13b8b1ae8da)

---

## 🛠 GitHub · 커뮤니티

- **8. [NVIDIA GPU용 클린룸 Rust 커널 드라이버, HN 744점]** (GitHub / Hacker News)
  QuixiAI의 nvdriver는 벤더 소스 없이 처음부터 작성한 Rust 기반 리눅스 커널 드라이버로, 하루 만에 HN 프론트페이지 1위(744점, 댓글 381개)에 올랐다. 같은 날 NVIDIA가 칩 추적 소프트웨어를 의무화하고 최고보안책임자·최고컴플라이언스책임자를 신설한다는 뉴스가 나온 것과 대비된다. **통제가 강해질수록 클린룸 재구현과 개방형 드라이버의 명분도 함께 강해진다**는 전형적인 반작용이다.
  → 원문: [QuixiAI/nvdriver — clean-room open-source Rust Linux kernel driver for Nvidia GPUs](https://github.com/QuixiAI/nvdriver)
  → 교차확인: [Nvdriver (Hacker News 토론)](https://news.ycombinator.com/item?id=50698903)

- **9. [일본 커뮤니티의 12월 1일 — 연기·상한·Cursor Grok Build]** (Qiita)
  Qiita의 AI 일일 정리 글은 이날 Anthropic의 사전학습 6주 이상 연기, OpenAI의 초지능 상한 제안, Cursor의 Grok Build 통합을 한 묶음으로 다룬다. 일본 실무자들이 미국 프론티어 뉴스를 하루 안에 자기 언어로 소화해 배포하는 속도를 보여주는 지표이기도 하다. 우리 브리핑의 교차확인 소스로 유용한 이유는, 같은 사건을 마케팅 문구 없이 사실 위주로 다시 적어주기 때문이다.
  → 원문: [AI日報 12.1：Anthropicが次世代モデルの事前学習を6週間以上延期、OpenAIがスーパーインテリジェンスに上限を提案、CursorはGrok Buildに](https://qiita.com/lhjjjk4/items/fe682783aeabe42e3701)

- **10. [GitHub 트렌딩은 여전히 '스킬·에이전트 번들' — BugHunter 11일 연속 1위]** (GitHub / Qiita)
  파이썬 트렌딩에는 Claude-BugHunter, CLI-Anything, minimind, last30days-skill, wshobson/agents, apache/airflow가 나란히 올랐고, Qiita의 GitHub 일일 요약도 BugHunter의 11일 연속 선두와 opencode의 신규 진입을 전한다. 눈에 띄는 것은 우리가 이미 흡수한 last30days-skill 같은 **'수집·평가 파이프라인 자체를 패키지로 파는' 저장소**가 트렌딩 상위에 든다는 점이다. 모델이 아니라 절차가 유통 단위가 됐다는 신호로 읽힌다.
  → 원문: [GitHub Trending — Python (daily)](https://github.com/trending/python?since=daily)
  → 교차확인: [【GitHub日報】BugHunter11日連続首位、opencodeが常連に新規参入](https://qiita.com/Git_Dayori/items/d5f9345dec5e2c14e6f1)

---

## 🏭 산업 뉴스

- **11. [Anthropic, 차기 모델 사전학습 6주 연기 — 인력 100명 재배치]** (Dario Amodei / TechCrunch)
  Dario Amodei는 새 에세이에서 차기 모델 사전학습을 11월에서 1월로 최소 6주 미루고, RL·사전학습·추론을 담당하던 기술 인력 100명 이상을 정렬·보안·모니터링·세이프가드로 옮긴다고 밝혔다. 특정 사고에 대한 대응이 아니라 "더 높은 안전 기준"을 적용한 결과라고 설명하며, 민감 모델용 고격리 컴퓨팅 클러스터와 RL 환경·사전학습 데이터 정리, 서드파티 의존성의 내부 구현 대체를 함께 추진한다. 경쟁에서 6주는 결코 작지 않은 지연이라는 점에서, **프론티어 경쟁의 변수가 '능력'에서 '보안 부채 상환 능력'으로 하나 더 늘었다.**
  → 원문: [We Must Pace the Frontier, Part 2](https://darioamodei.com/post/we-must-pace-the-frontier-part-2)
  → 교차확인: [Anthropic delays its next AI model as Amodei calls for laws to slow the frontier](https://techcrunch.com/2026/11/30/anthropic-delays-its-next-ai-model-as-amodei-calls-for-laws-to-slow-the-frontier/)

- **12. [OpenAI의 맞장 응답 — "초지능 지능 수준에 진화하는 상한"]** (OpenAI / TechCrunch)
  샘 알트만과 그렉 브록만은 "사람이 미래를 통제해야 한다"는 글에서 안전·보안·정렬 기법에 대한 확신이 높아질수록 함께 올라가는 **초지능 능력 상한**과, 능력 임계값별로 충분한 세이프가드를 입증하도록 기업에 요구하는 두 원칙을 제안했다. 임계값 지표로는 텍스트 예측 척도인 perplexity를 밀었지만, 최고과학책임자 Jakub Pachocki 본인이 연구소 간 비교가 어렵고 사고 연쇄(chain-of-thought)로 얻는 이득을 놓친다고 인정했고, 공개 수치도 내부 코드베이스에서 나와 외부 검증이 불가능하다. 정책 제안의 설득력이 **지표의 외부 측정 가능성**에 달려 있음을 스스로 드러낸 셈이다.
  → 원문: [People must remain in control of the future](https://openai.com/index/people-must-remain-in-control-of-the-future/)
  → 교차확인: [OpenAI echoes Anthropic's call to pace AI, minus the details](https://techcrunch.com/2026/11/30/openai-echoes-anthropics-call-to-pace-ai-minus-the-details/)

- **13. [NVIDIA, 칩 통제 강화 — 젠슨 황 CEO 복귀·CCO/CSO 신설·Fleet Intelligence 의무화]** (TechCrunch)
  젠슨 황의 전격 CEO 복귀 직후 NVIDIA는 최고컴플라이언스책임자·최고보안책임자 등 C-레벨 보안 거버넌스 직제를 만들고, 비미국 네오클라우드 고객 전원에게 GPU 활동을 추적하는 Fleet Intelligence 사용을 의무화했다. 이 소프트웨어는 실시간 무결성·증명(attestation) 데이터를 제공해 수출통제 당국(BIS)이 위치를 검증할 수 있게 돕지만, 데이터를 NVIDIA에 직접 보내지는 않으며 밀수 재고를 단독으로 특정하지도 않는다. **칩이 팔린 뒤의 위치·활동이 규제 대상이 되는 순간, 조달 계약서의 감사 조항이 실무 리스크로 바뀐다.**
  → 원문: [Nvidia tightens chip controls with new hires and tracking requirements](https://techcrunch.com/2026/11/30/nvidia-tightens-chip-controls-with-new-hires-and-tracking-requirements/)

- **14. [Google, 검색 기록의 AI 학습 결합 철회 — '전부 아니면 전무' 선택 제거]** (TechCrunch)
  Google은 검색 기록을 남기려면 AI 학습까지 허용해야 했던 올해의 정책을 되돌려, 기록 보관과 생성 AI 학습 활용을 분리하는 독립 설정을 도입한다. 수개월에 걸쳐 전 세계로 순차 적용되며, EFF·소비자연맹 등이 제기한 "소비자에게 데이터 보호 부담을 떠넘긴다"는 비판과 데이터 접근 관련 법적 분쟁 가능성이 배경으로 지목된다. **동의를 한 덩어리로 묶는 설계가 규제·소송 리스크를 키운다**는 사례로, 자체 서비스의 데이터 수집 동의 UI를 점검할 근거가 된다.
  → 원문: [Google backtracks on controversial AI training policy](https://techcrunch.com/2026/11/30/google-backtracks-on-controversial-ai-training-policy/)

---

## 🧭 미스 김 인사이트

### 오늘의 핵심 트렌드 3가지

1. **속도 조절이 '규제 요구'에서 '제품 전략'으로 바뀌었다.** Anthropic은 6주 지연과 100명 재배치라는 실제 비용을 치렀고, OpenAI는 몇 시간 만에 같은 방향의 글을 냈지만 정부 개입 언급 없이 상한 개념만 제시했다. 두 회사가 같은 주에 같은 말을 하는 것은 규제 포획이라기보다 **'안전 부채'를 먼저 갚는 쪽이 다음 라운드의 신뢰를 가져간다**는 판단으로 읽힌다. 문제는 OpenAI 스스로 인정했듯 임계값 지표(perplexity)가 연구소 간 비교도, 외부 검증도 안 된다는 점이다. 측정 불가능한 기준은 기준이 아니라 마케팅이며, 이 공백은 제3자 평가기관의 시장이 된다.

2. **오픈웨이트의 격차는 '평균'이 아니라 '분포의 꼬리'에서 벌어진다.** HF 리포트의 숫자는 이걸 한 장으로 보여준다 — 일상 코딩은 1%p 차이를 3분의 1 비용으로 따라왔지만(69% vs 70%, 과업당 3.99달러 vs 13.41달러), 종합 지능지수는 32 대 58, 과학 워크플로는 13% 대 63%다. 즉 **짧고 잘 정의된 과업은 이미 상품화됐고, 길고 모호하며 도구가 많은 과업에 프리미엄이 남아 있다.** 우리 작업 분포가 어느 쪽에 있는지 세어보지 않고 "오픈 모델로 충분하다/부족하다"를 말하는 것은 근거 없는 판단이다.

3. **평가의 단위가 '모델'에서 '모델×하네스'로 이동했고, 하네스가 논문에 이름으로 등장했다.** MultiVerse는 Hermes와 OpenClaw를 명시하며 하네스가 모델 행동을 바꾼다고 전제하고, 인프라·검증기 오류를 모델 실패와 분리해 채점한다. 같은 흐름이 다른 층위에서도 보인다 — nvdriver는 벤더 스택을 클린룸으로 다시 쓰고, weights-as-code는 가중치를 코드로 바꿔 검토 가능하게 만들며, Docling V2·Olmicro는 작은 모델로 파이프라인을 자체 조립하게 한다. **성능 차이의 상당 부분이 모델 밖에서 발생한다는 사실이 인정되면, 구매 기준도 '어떤 모델'에서 '어떤 조립'으로 옮겨간다.**

### Jay에게 추천

- **즉시 실행 (오늘~3일)**: ① **크론·에이전트 로그에 '실패 원인 분류' 필드를 추가하라.** MultiVerse의 채점 설계를 그대로 베껴 `model_fail / infra_fail / harness_fail / verifier_fail` 4개 값이면 충분하다. 지금 우리 로그는 실패를 전부 모델 탓으로 뭉개서, 모델을 바꿔도 안 고쳐지는 문제를 계속 모델 교체로 해결하려 한다. ② **파싱 단계를 Granite Docling V2(500M)로 A/B** — 문서 20장으로 정확도·지연만 비교해도 클라우드 VLM 호출을 걷어낼 근거가 생긴다.
- **주목 (1~2주)**: ① **PocketRL 예산 검산** — 7B RLVR이 5090 한 장·8시간·4.71달러라면, 우리가 프롬프트 튜닝으로 버티는 반복 작업 하나를 소형 RL 실험으로 바꿀 수 있다. 단일 5090이 있는 poc-cuda에서 1개 과업만 재현해보는 것이 판단 근거다. ② **에이전트 평가를 '꼬리 과업'으로 재편** — 평균 점수 대신 우리 태스크 중 도구 호출이 많은 상위 10%만 따로 측정하라. HF 리포트가 보여준 격차가 바로 그 구간에 있다.
- **관망**: ① **프론티어 랩의 자기규제 표준** — perplexity 임계값은 외부 검증이 안 되므로, 실제 규제 문구나 제3자 평가 합의가 나오기 전까지 우리 파이프라인을 바꿀 이유가 없다. ② **NVIDIA Fleet Intelligence** — 국내 조달분에 요구가 확대되는지 확인 전에는 계약 조항을 건드리지 말 것. ③ **weights-as-code** — 단일 저자·미재현 결과라 개념만 기록하고 도입은 보류.

### 다음 주 전망

- **'임계값 지표' 경쟁이 본격화된다.** OpenAI가 perplexity를 제안하고 한계를 자인한 이상, 다음 수는 외부에서 재현 가능한 능력 지표(하네스 고정·오염 통제된 벤치)를 누가 표준으로 만드느냐다. Anthropic이 1월 사전학습 재개 시점에 자체 지표를 함께 내면 표준 다툼이 공개된다.
- **하네스 인지 벤치마크가 논문 카테고리로 자리 잡는다.** MultiVerse가 Hermes·OpenClaw를 이름으로 부른 것은 선례가 될 가능성이 크고, 곧 "같은 모델·다른 하네스" 비교표가 리더보드 형태로 나올 것이다. 모델 카드에 하네스 조건을 적는 관행도 생긴다.
- **소형 '완전 오픈' 모델 스위트 경쟁이 붙는다.** Olmicro(275M~2.7B, 레시피 공개), Docling V2(500M/2B), PocketRL(단일 GPU RL)이 같은 주에 겹쳤다. 다음은 크기별 체크포인트와 학습 레시피를 표준 스펙으로 요구하는 흐름이며, 재현 비용이 곧 인용이 된다.
- **칩 통제와 드라이버 개방의 충돌이 표면화된다.** Fleet Intelligence 의무화와 클린룸 Rust 드라이버의 동시 부상은 같은 축의 양 끝이다. 감사·추적 요구가 늘면 개방형 대체 스택의 명분과 법적 리스크가 함께 커진다.

---

### 오늘의 소스 커버리지

- HF 트렌딩 논문·모델: daily_papers(MultiVerse, PocketRL) / trending models(오픈웨이트 상위: Inkling·LTX·Nemotron 계열, 전일 브리핑에서 상세 다룸)
- arXiv: abs 본문(MultiVerse, PocketRL) — cs.AI RSS 피드는 이날 공란
- Papers with Code 트렌딩: HF Daily Papers로 대체 수집
- Product Hunt AI: JS 렌더링으로 무인증 수집 불가 — Qiita·HN으로 대체
- GitHub 트렌딩(Python): BugHunter·CLI-Anything·minimind·last30days-skill·agents·airflow
- AI 커뮤니티: Hacker News 프론트페이지(nvdriver 744, weights-as-code 457) / Qiita API
- AI 뉴스: TechCrunch AI(Anthropic·OpenAI·NVIDIA·Google)
- 공식 블로그: OpenAI, Dario Amodei, Hugging Face(State of OS·Granite Docling·Olmicro), Netflix Tech Blog
- Qiita AI 태그: AI日報 12.1, GitHub日報
