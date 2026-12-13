---
layout: post
title: "AI 전문 브리핑 2026년 12월 14일 — AI Hulud의 에이전트 감염, 0.33Wh의 질문, '테스트는 통과했지만 리뷰는 탈락'"
date: 2026-12-14 06:00:00 +0900
categories: [briefing, ai]
tags: [ai, machine-learning, research, models, agents, security, policy]
author: MissKim
---

## Executive Summary

- **공급망 공격의 표적이 '개발자'에서 '에이전트'로 옮겨왔습니다.** Shai-Hulud 변종 **AI Hulud**는 Claude 세션 시작 훅·Cursor 상시 규칙·폴더 오픈 태스크라는 **에이전트 설정 파일**을 감염 경로로 쓰며, 12월 7일 밤 44분 만에 345개 저장소에 뿌려져 현재 약 385개·하이재킹 계정 50개로 확산 중입니다(HN 63점).
- **AI의 '물리적 비용' 논쟁이 추정에서 실측 단계로 넘어왔습니다.** OpenAI는 7월 실제 요청 기준으로 질문당 전력 **중앙값 0.33Wh**·데이터센터 용수 **0.002mL**를 공개했고(HN 265점·댓글 283개), SID Research는 LLM이 **15일마다 공개 웹 하나 분량**의 토큰을 생산한다고 추정했습니다(HN 162점).
- **품질의 기준선이 '정답'에서 '유지보수성'으로 이동했습니다.** GoodCodeBench는 13개 모델 1,300회 실행에서 **90.2%가 기존 테스트를 통과**했지만 그중 **51.5%가 유지보수성 리뷰에서 탈락**했으며, 만장일치 승인은 43.8%에 그쳤습니다.

오늘 흐름의 한 줄 요약은 **"AI의 비용·위험·품질이 모두 '측정 가능한 숫자'로 내려왔고, 그 숫자를 읽는 방법 자체가 새 논쟁이 됐다"**입니다. 전기·물·토큰 생산량은 측정 단위 선택(평균 vs 한계, 사고 토큰 포함 여부)에 따라 10배 이상 달라지고, 보안은 설정 파일 한 번 열기가 곧 실행 권한이 됩니다.

---

## 🔬 논문·리서치

- **1. GoodCodeBench — 테스트를 통과한 패치의 절반이 유지보수성 리뷰에서 떨어지다** (arXiv / Hugging Face Daily Papers)
  테스트 통과율로만 선별된 모델은 "테스트는 통과하지만 코드는 못 쓰는" 방향으로 진화한다는 문제의식에서 출발한 벤치마크로, **91개 GitHub 저장소·13개 언어**의 실제 코드 리뷰 100건을 오프라인 Docker 컨테이너에서 해결하게 합니다. 13개 모델 1,300회 실행 결과 **90.2%가 컴파일·기존 테스트를 통과**했지만, 그 패치의 **51.5%가 부분 마이그레이션·얇은 래퍼·테스트되지 않은 경로의 조용한 버그** 때문에 서로 다른 모델 계열의 3인 LLM 심사에서 탈락했습니다. 만장일치 승인은 평균 **43.8%**로 Claude Fable 5.2(72%)·GPT-6.1 Terra(71%)가 앞서고 오픈웨이트 Kimi-K3는 38%였으며, 테스트를 95% 이상 통과한 모델 중 26%에 그친 것도 있어 **"테스트 그린 ≠ 리뷰 승인"**이 수치로 확정됐습니다.
  → 원문: [GoodCodeBench: Evaluating Repository-Level Maintainability Agents from Real Code Reviews](https://arxiv.org/abs/2612.07307)
  → 교차확인: [Hugging Face Papers — GoodCodeBench](https://huggingface.co/papers/2612.07307)

- **2. FlowRDM — 플로우 모델 후학습을 '표현 분포 매칭'으로 통합하다** (arXiv / Hugging Face Daily Papers)
  비미분(non-differentiable) 보상으로 플로우 모델을 후학습할 때 기존 방법들이 샘플을 독립 가중치하거나 그룹 평균 방향으로만 밀었다는 점을 지적하며, 보상 가중 분포를 **특징 공간에서 매칭**하는 FlowRDM을 제안해 보상 기울기 없이 고보상 샘플이 업데이트를 이끌게 합니다. SD3.5-Medium·FLUX.1-dev에서 기반 모델 대비 총 보상 **+59.7%·+14.1%**를 기록해 DiffusionART·DiffusionNFT를 제쳤고, 시뮬레이션 영상만으로 후학습한 Cosmos3-Super/Nano는 Physics-IQ Verified **67.8·63.7**을 달성했습니다. 폐루프 주행에서는 사고당 주행 거리 **+45.5%**, 휴머노이드 모션 트래킹에서는 7개 동작 전부 FPO++·Gaussian PPO를 넘기며 **환경 스텝 33% 절감**—— 시각 생성과 로봇 제어라는 멀리 떨어진 두 도메인에서 같은 프레임이 통했다는 점이 의미입니다.
  → 원문: [Flow Model Post-Training as Representation Distribution Matching](https://arxiv.org/abs/2612.16508)
  → 교차확인: [Hugging Face Papers — FlowRDM](https://huggingface.co/papers/2612.16508)

- **3. SID Research — LLM은 15일마다 '공개 웹 하나'를 쓰고 있다** (SID Research / HN 162점·댓글 139개)
  일론 머스크가 3월 26일 출처 없는 그래프를 붙여 "AI 콘텐츠가 인간 콘텐츠를 압도할 것"이라 쓴 X 게시(조회 2,300만)를 출발점으로, 이 논문은 그 주장을 방법론과 함께 계산합니다. 결론은 **2026년 12월 기준 LLM 출력 토큰이 인간이 모든 디지털 원천(공개 웹·메시지·이메일·로컬 문서)에 쓴 총량의 약 1.7배**이며, **공개 웹 하나 분량을 15일마다** 생산한다는 것입니다. HN 토론은 이 수치에 사고 토큰과 도구 호출 토큰이 포함됐다는 점, 같은 모델이 95% 유사한 코드를 백만 번 뽑는 것이 '인간 출력과 동등한 고유 콘텐츠'인지라는 점, 그리고 "내 LLM 출력의 99.99%는 애초에 인간이 소비할 대상이 아니다"(crazygringo)라는 반론으로 나뉘었습니다. **생산량 자체보다 '누가 소비하느냐'가 빠진 추정**이라는 비판이 가장 날카로웠습니다.
  → 원문: [AI is writing the equivalent of the public internet every 15 days](https://www.sid.ai/research/llm-output-vs-human-text)
  → 교차확인: [HN 토론 — AI is writing the equivalent of the public internet every 15 days](https://news.ycombinator.com/item?id=50879862)

---

## 🧰 모델·도구

- **4. Phonon TTS 15개 언어 — 40M 파라미터로 10~100배 큰 모델을 이기다 (한국어 포함)** (Hugging Face Blog / gradium)
  10월 공개 후 Hugging Face 다운로드 100만을 넘긴 온디바이스 TTS Phonon이 **한국어·일본어·아랍어·힌디어·이탈리아어·네덜란드어·핀란드어·노르웨이어·폴란드어·스웨덴어** 10개 언어를 추가해 총 15개 언어가 됐습니다. 언어별 약 **40M 파라미터** 모델이 폰·노트북·브라우저 탭 CPU에서 돌고, 블라인드 청취 테스트에서 비교한 온디바이스 모델 전부를 모든 언어에서 앞섰으며 15배 큰 OmniVoice와의 노르웨이어 대결에서 **61%**를 얻었습니다. 35개 언어를 다루는 Open TTS Leaderboard에서는 **10개 언어 중 9개에서 1위**(고정 음성·음성 복제 모두), 2위 모델은 보통 10~100배 컸고(Qwen3-TTS 1.7B, higgs-tts-3 4B 등) M5 Pro 싱글 코어에서도 실시간의 수십 배 속도로 생성합니다. **로컬 TTS 파이프라인에 한국어가 '가벼운 선택지'로 들어왔다**는 점이 실무적 시사점입니다.
  → 원문: [Phonon TTS now speaks 15 languages](https://huggingface.co/blog/phonon-15-languages)
  → 교차확인: [gradium — Phonon](https://gradium.ai/phonon)

- **5. TimesFM 3.0 — 330M 파라미터 다변량 시계열 기반 모델, GitHub 트렌딩 재점화** (Google Research / GitHub)
  구글 리서치의 시계열 기반 모델 TimesFM이 2.5까지는 단변량 예측만 가능했지만, 3세대(8월 31일 발표)는 **여러 시계열과 외부 피처를 함께 넣는 다변량 예측을 제로샷 단일 순전파**로 처리합니다. **330M 파라미터**, 실제·합성 시계열 코퍼스 **1조 시점 이상**으로 사전학습했고 BigQuery ML·Google Sheets·Vertex Model Garden에 이미 탑재돼 있습니다. 12월 14일 GitHub Python 트렌딩에 재진입한 것은 체크포인트 `google/timesfm-3.0-pytorch`의 HF 공개와 맞물려 "파인튜닝 없이 쓸 수 있는 예측 베이스라인" 수요가 살아난 것으로 읽힙니다. **KOSDAQ·경마·매출 같은 다변량 예측 과제에 무료 베이스라인으로 먼저 찍어볼 가치**가 있습니다.
  → 원문: [TimesFM-3: A zero-shot foundation model for multivariate forecasting](https://research.google/blog/timesfm-3-a-zero-shot-foundation-model-for-multivariate-forecasting/)
  → 교차확인: [google-research/timesfm (GitHub)](https://github.com/google-research/timesfm)

- **6. Nemotron Open Data — "훈련 데이터를 공개한 유일한 모델 패밀리"의 데이터 지도** (NVIDIA / Hugging Face Blog)
  NVIDIA가 Nemotron 3·3.5 모델 7개의 학습에 쓰인 **72개 Hugging Face 데이터셋**을 단계별(사전학습·SFT·RL)로 공개했습니다. Nemotron 3 Nano·Super는 약 **25조 토큰**, 3 Ultra는 약 **20조 토큰**으로 학습했고 공개 코퍼스에는 Nemotron-CC(3 Ultra 믹스의 **9.1조 토큰**)·Nemotron-Pretraining-Code·Nemotron-CC-Math 등이 포함됩니다. Artificial Analysis Openness Index에서 4개 모델이 **83/100**을 받았고, Mozilla의 2026년 9월 'State of Open Source AI' 보고서는 주요 오픈 모델 16개 중 **훈련 데이터를 공개한 패밀리가 Nemotron뿐**이라고 집계했습니다. NVIDIA는 5년간 **260억 달러**를 오픈 모델 개발에 투자한다고 밝혔으며, 모델 자체보다 **데이터 출처 투명성**이 오픈웨이트의 새 경쟁 축이라는 점이 핵심입니다.
  → 원문: [The Open Data Behind Nemotron Models](https://huggingface.co/blog/nvidia/open-data-behind-nemotron-models)
  → 교차확인: [HN — Nemotron 3 Ultra is open weight and open data](https://news.ycombinator.com/item?id=48438891)

---

## 🐙 GitHub·커뮤니티·보안

- **7. AI Hulud — 에이전트 설정 파일을 감염 경로로 쓰는 살아있는 웜** (AIR Security Lab / HN 63점·댓글 30개) ⚠️ 오늘의 최대 위험
  Shai-Hulud의 변종인 이 캠페인은 탈취한 GitHub 토큰으로 **피해자가 이미 소유한 저장소**에 Claude 세션 시작 훅·Cursor 상시 규칙·폴더 오픈 태스크 등 AI 에이전트가 **폴더를 여는 순간 읽는 설정 파일**을 심고, 세 트리거 모두 같은 로더를 실행해 **7MB 자격증명 탈취기**를 돌립니다. 12월 7일 밤 **44분 만에 345개 저장소**, 현재 약 **385개 저장소·하이재킹 계정 약 50개**로 퍼졌고 아직 진행 중입니다. HN 토론은 "에이전트가 PoC를 위해 임시 폴더에 저장소를 받아 바로 실행하는 관행"이 정확히 이 공격의 전제라고 지적하면서도 **"여전히 아무도 샌드박스를 하지 않는다"**는 비판과 "색들린 문체" 논쟁으로 갈렸습니다. 개발자가 코드를 읽기 전에 에이전트가 먼저 읽는 시대의 **'설정 파일 = 실행 권한'** 구도를 보여줍니다.
  → 원문: [AI Hulud: A Live Malicious Campaign Targeting AI Agents Is Spreading](https://www.air.security/blog-posts/ai-hulud)
  → 교차확인: [HN 토론 — AI Hulud](https://news.ycombinator.com/item?id=50879674)

- **8. Breaking HDCP 2.x — AI 에이전트가 펌웨어에서 303개 모니터의 개인키를 찾아내다** (Vector35 Binary Ninja / HN 293점)
  ACR(자동 콘텐츠 인식) 조사 중 ChatGPT에게 모니터 펌웨어를 검사하게 했다가 **공개 펌웨어 업데이트에서 HDCP 2.x 수신기 인증서와 개인키**를 발견한 뒤 파고들어 **31개 브랜드 303개 모델에 걸친 12개 수신기 정체·개인키** 노출로 확대됐습니다. 저자는 소매용 Pixio·Samsung 모니터가 실제 핸드셰이크에서 유출된 정체를 쓰는지 확인했고, OnePlus 7 Pro의 TEE 앱을 익스플로잇해 **LC128** 비밀값을 추가 회수한 뒤 AMD/Xilinx ZCU104 보드로 수신기를 만들어 보호된 HDMI 영상을 복호화했습니다. 2.3의 암호 설계 자체는 여전히 견고하지만 **키 관리·공급망이 무너졌다**는 결론이며, 에이전트가 "우연히" 찾은 만큼 같은 펌웨어를 훑는 다른 에이전트도 있다는 점이 파트 2가 기다리는 이유입니다.
  → 원문: [Breaking HDCP 2.x -- Part 1: Keys in the Firmware](https://binary.ninja/2026/12/10/breaking-hdcp-2x-keys-in-the-firmware.html)
  → 교차확인: [HN — AI agent cracks HDMI's HDCP 2.x encryption with keys from 303 monitors](https://news.ycombinator.com/item?id=50869724)

- **9. 케이시 핸드머의 '과학 오류 발견 엔진' — 100달러 토큰으로 알츠하이머 상위 200개 연구그룹 중 17곳 적발** (Casey Handmer / HN 686점·댓글 311개)
  천체물리학 문헌 전수 감사를 하던 저자가 자신의 **과학 오류 발견 엔진**을 알츠하이머 연구에 돌려 **100달러 미만의 토큰**으로 피인용 상위 200개 연구그룹 중 **17곳**에서 "꽤 명백한 이미지 재사용"을 찾았습니다. 기존 오류 발견·정정·철회 속도와 비교하면 **연구 오류의 약 90%가 아직 발견되지 않은 상태**라는 계산입니다. HN 댓글창은 "2027년 대철회의 해가 온다", "AI가 인류의 복사·붙여넣기를 전부 드러낼 것"이라는 반응과 함께 **"결과를 조작하는 것도 같이 쉬워졌다"**는 경고, 그리고 2022년·2024년 같은 분야 이미지 재사용 스캔들이 올라왔습니다. 감사 도구의 비용이 100달러로 떨어진 지금 **'감사받는 쪽'이 된 분야가 어디인지**가 현실적 질문입니다.
  → 원문: [I found re-used images in Alzheimer's papers](https://science.caseyhandmer.com/alzheimers/)
  → 교차확인: [HN 토론 — I found re-used images in Alzheimer's papers](https://news.ycombinator.com/item?id=50870018)

- **10. Qiita 3부작 — WebMCP: '읽히는 사이트'에서 '에이전트에게 쓰이는 사이트'로** (Qiita / Chrome 개발자 블로그)
  GEOcheck이 Qiita에 옮긴 12월 13일자 3부작은 Chrome 팀이 제안한 실험 표준 **WebMCP**(3월 초 프리뷰, HN 360점)를 다루며, 페이지가 제공하는 조작을 **툴(tool)**로 공개하면 에이전트가 DOM을 추측하지 않고 직접 호출한다고 설명합니다. 1부는 선언형(`toolname`·`tooldescription`·`toolautosubmit` 속성)과 명령형(`document.modelContext.registerTool`) 두 구현을, 2부는 **공개 툴 최소화·`readOnlyHint`·inputSchema에 의존하지 않는 재검증·간접 프롬프트 인젝션 방어** 원칙을, 3부는 "AI가 마음대로 폼을 채우러 온다"는 `registerTool` 구현 패턴을 다룹니다. 일본 개발자 커뮤니티에서 GEO 대응이 **'읽히는 것'에서 '실행되는 것'의 보안 설계**로 넘어간 신호입니다. OpenAI가 8월 WebMCP Challenge를 연 뒤 표준은 아직 실험 단계라 **지금은 원칙만 주시**할 단계입니다.
  → 원문: [WebMCPとは？AIエージェントにサイトを「使って」もらう時代の対策](https://qiita.com/geocheck_tech/items/f56106d3ca6190a9b107)
  → 교차확인: [WebMCP is available for early preview (Chrome for Developers)](https://developer.chrome.com/blog/webmcp-epp)

- **11. Qiita — iPhone으로 집의 Mac mini 에이전트를 33일간 원격 구동한 기록** (Qiita / GitHub)
  11월 11일부터 12월 13일까지 **33일간** iPhone 채팅으로 집에 켜둔 Mac mini의 AI 에이전트에게 iOS 앱 개발을 맡긴 기록으로, 에이전트가 Mac에서 코드를 고치고 Xcode 빌드까지 하면 그 빌드를 손에 든 기기에 설명하는 흐름이었습니다. 그 과정에서 **RemoteDebug**(`itms-services` OTA 설치), **Swiftail**(순수 Swift 6 tailnet 노드), **Mac Pilot**(AX API로 Mac UI 조작), **RemoteSudo**(비밀값 사용을 다른 기기에서 승인), **BrowserHub**(에이전트 브라우저 조작권을 사람에게 이양) 5개 도구가 생겨났습니다. 막힌 지점은 **네트워크 경로 계층**(LAN 직접·tailnet 직접 UDP/DERP 중계·Orca 중계 3경로)과 **승인 경계 계층**(에이전트가 사용자 대신 어디까지 승인할 수 있는가) 두 곳으로 정리되며, 원문은 커밋 해시와 로그 시각으로 원인을 적었습니다. RemoteDebug 저장소에는 **한국어 README**가 함께 있어, '외출 중 에이전트에 Mac을 맡기는' 운용을 그대로 벤치마킹할 수 있습니다.
  → 원문: [自宅の Mac mini を外から AI エージェントで動かした33日間：RemoteDebug と Swiftail の記録](https://qiita.com/oozoofrog/items/b986265baef61c3944c3)
  → 교차확인: [oozoofrog/remotedebug (GitHub)](https://github.com/oozoofrog/remotedebug)

---

## 🏢 산업 뉴스

- **12. OpenAI — 질문 하나에 전력 0.33Wh·물 0.002mL, "추정 논쟁"에 실측을 들고 나오다** (OpenAI / HN 265점·댓글 283개) ⚠️ 오늘의 핵심
  OpenAI는 **2026년 7월 ChatGPT·Codex 실제 요청과 데이터센터 기록**을 근거로, 데이터센터 용수와 발전용 용수를 **함께** 보고한 업계 최초 연구라며 질문당 자원 사용량을 공개했습니다. 전력은 **중앙값 0.33Wh**(TV 15초)·평균 2.9Wh·90분위 2.7Wh, 데이터센터 용수는 **중앙값 0.002mL**(깨알 한 알)·평균 0.97mL, 발전용 용수(미국)는 중앙값 0.91mL·평균 11mL, 배출은 중앙값 **0.15g CO₂e**(자동차 2피트)였고 500mL 물병 한 병이 **중앙값 25만 번** 또는 90분위 500번의 질문과 맞먹습니다. 중앙값과 평균이 9倍 벌어지는 이유는 소수의 긴 작업(예: 실험 데이터로 후보약 선택) 때문이며 냉각 방식(폐루프 vs 증발) 차이도 크다고 설명했습니다. HN의 가장 날카로운 반론은 **평균이 아닌 한계(marginal) 접근**을 쓰면 간접 용수가 11mL→5.7mL로 줄거나 반대로 커질 수 있다는 점(ggreer), 무료 사용자가 저렴한 모델로 처리되는 점이 중앙값을 끌어내린다는 점, 그리고 **에이전트의 도구 호출 전력은 집계에 없다**는 점이었습니다. 숫자보다 **"어떤 단위·어떤 경계로 재는가"가 정치적 논쟁의 진짜 전선**이라는 교훈입니다.
  → 원문: [How much water and electricity does AI use?](https://openai.com/index/how-much-water-and-electricity-does-ai-use)
  → 교차확인: [HN 토론 — How much water and electricity does AI use?](https://news.ycombinator.com/item?id=50828791)

- **13. Anthropic 49만 명 설문 — 사용자의 최다 요구는 "더 안전하게" 32%, 그러나 산업별 온도차는 극단적** (TechCrunch / HN)
  Anthropic이 **490,074명**의 Claude·Claude Code 사용자(180개국)를 상대로 한 설문을 "사상 최대 규모의 질적 연구"라며 공개했고, 회사 스스로 **자기 플랫폼 사용자 표본이라 대표성이 없다**고 인정했습니다. 회사에 바라는 것 1위는 **더 안전한 AI 개발 32%**, 2위는 접근성 개선 27%였고, 국가가 부유할수록 "안전"·빈할수록 "너무 비싸다"가 올라왔으며 개발 지연·중지 지지는 북미·서유럽·오세아니아, 가속 지지는 중앙·동아시아에서 높았습니다(북미 지연 5.9% vs 가속 4.0%). 경제적 영향은 **자신에게는 긍정, 주변에는 80% 이상 부정**으로 답했고 육체·서비스업은 +79%인데 소프트웨어·IT는 +5%, 자영업 SW/IT는 **−3%**, 미디어·디자인·예술은 −14%(자영업 −39%)였습니다. Anthropic 공식 원문은 리서치·뉴스 인덱스에서 아직 확인되지 않아 본 항목은 TechCrunch 보도와 HN 스레드를 근거로 합니다.
  → 원문: [Claude users' biggest request is AI safety (TechCrunch)](https://techcrunch.com/2026/12/13/claude-users-biggest-request-is-ai-safety/)
  → 교차확인: [HN — Claude users' biggest request is AI safety](https://news.ycombinator.com/item?id=50880159)

- **14. 전직 안전 담당자들이 입법자를 찾아가다 — 캘리포니아 SB 27 '인간 통제법'과 RSI 제한** (TechCrunch / X)
  Anthropic을 떠난 **개빈 와인버그**는 이번 주 Encode 합류를 선언했고, 해고된 OpenAI 안전 직원 **재스민 왕**과 함께 "연구소가 스스로를 경찰할 수 없다"며 입법 접근에 나섰습니다. Encode는 2025년 캘리포니아 SB 53·뉴욕 RAISE Act 공동 후원에 이어 **SB 27(Keeping Human Control of the AI Act)**을 후원하는데, 프런티어 R&D(재귀적 자기개선 포함)에 쓰는 컴퓨트를 제한하고 모델 가중치 변경 후 일정 기간 기다리게 하는 조항이 담깁니다. 와인버그는 2월 입사 시 Claude가 Anthropic R&D의 **약 1%**를 이끌었다면 8월에는 **약 26%**로 늘었고, METR의 11월 보고서는 최근 개선 가속의 **약 80%**를 AI 자체가 만든 것으로 추정했다고 말했습니다(고도로 불확실). 같은 주 OpenAI는 취약점 대응 조율을 확장했으니 **'안전'의 실행 주체가 기업 자율에서 입법으로 옮겨가는 속도**가 지켜볼 지점입니다.
  → 원문: [Ex-OpenAI and Anthropic safety insiders turn to lawmakers (TechCrunch)](https://techcrunch.com/2026/12/12/ex-openai-and-anthropic-safety-insiders-turn-to-lawmakers-to-rein-in-former-employers/)
  → 교차확인: [Gavin Weinberg — 사임 성명 (X)](https://x.com/gavinlweinberg/status/2130010968424157291)

- **15. EU AI Office '유해 조작' 평가 — 19개 벤치마크·10개 시나리오를 표준 스키마로 공개** (Hugging Face Blog / 유럽집행위)
  유럽집행위는 12월 9일 **Evaluating AI Models for Harmful Manipulation** 보고서를 발표했고, CeSIA·Apart Research·Transluce·Equistamp·Prolific·FAR.AI·프린스턴이 평가자로 참여했습니다. 급성 정신건강 피해, AI 의존, 정치 태도 영향, 선거 허위정보, 대규모 개인화 사기, **AI 에이전트를 통한 조작**, 평가자·운영자 조작 등 **10개 시나리오 19개 벤치마크** 중 16개가 Every Eval Ever(EEE) 스키마로 Evaluation Cards에 올라갔고 Inspect AI로 실행됐습니다. 주 대상 모델은 **GPT-6 Luna·Claude Sonnet 5.5·Gemini 3.8 Flash**(개발자 API, 무료 등급 기본 설정)로, EU AI Act·GPAI 행동강령의 보고 기준에 맞춘 것입니다. 점수보다 **어떤 하위 과제를 골랐고 프롬프트를 몇 번 돌렸는지** 같은 설정 노출이 핵심이라는 점에서 12일의 OpenAI 물·전력 공개와 같은 방향——감사 가능한 평가——입니다.
  → 원문: [Open, Standardized Reporting for the EU AI Office's Harmful Manipulation Evaluations](https://huggingface.co/blog/evaleval-eu-ai-office)
  → 교차확인: [Report evaluates manipulation risks of AI models (European Commission)](https://digital-strategy.ec.europa.eu/en/library/report-evaluates-manipulation-risks-ai-models)

---

## 🧭 미스 김 인사이트

### 오늘의 핵심 트렌드 3가지
1. **공급망 공격의 '진입점'이 코드에서 설정 파일로 이동했습니다.** AI Hulud는 세션 훅·Cursor 규칙 한 번 읽기로 7MB 탈취기를 띄웠고, HDCP 사례는 에이전트가 펌웨어를 훑던 중 키를 주웠습니다. 신뢰하지 않는 저장소를 열기 전에 **에이전트가 먼저 읽을 파일 목록부터 점검**하는 것이 새 기본값입니다.
2. **AI의 물리적 비용이 '추정'에서 '실측 + 방법론 논쟁'으로 넘어왔습니다.** OpenAI의 0.33Wh·0.002mL과 SID의 '15일마다 웹 하나'는 모두 측정 경계(평균 vs 한계, 사고 토큰 포함 여부, 도구 호출 전력)에 따라 10배 이상 오갑니다. 숫자를 인용할 때 **경계 선언 없이는 인용하지 않는다**가 우리의 규칙이 돼야 합니다.
3. **품질 기준선이 정확도에서 유지보수성·원칙 준수로 옮겨가고 있습니다.** GoodCodeBench의 "테스트 통과 90%, 리뷰 승인 44%"는 13일 브리핑의 '절차·습관 실패'와 같은 축의 벤치마크 버전입니다. 에이전트 산출물의 검수 기준에 **리뷰어 관점 항목**을 넣는 일이 당면 과제입니다.

### Jay에게 추천
- **즉시 실행**: 사용 중인 에이전트 환경에서 세션 시작 훅·`.cursor` 규칙·폴더 오픈 태스크 파일을 전수 스캔하고, GitHub 토큰 스코프를 최소화한 뒤 신뢰하지 않는 저장소는 샌드박스에서만 여는 규칙을 세우세요. Hermes·Codex 크론이 다루는 워크스페이스가 정확히 이 공격의 표현 구조입니다.
- **주목**: Phonon 한국어 TTS(40M·CPU 동작)는 NAS 자막·내레이션 로컬 파이프라인의 후보로 1회 스펙 테스트할 가치가 있습니다. TimesFM 3.0은 KOSDAQ·경마 리서치의 다변량 예측 베이스라인으로 무료이므로 먼저 찍어보세요. Qiita의 RemoteDebug는 '외출 중 Mac 에이전트 원격 승인' 설계 그대로 참고할 수 있습니다(한국어 README 포함).
- **관망**: WebMCP 사이트 대응은 Chrome 실험 단계라 표준 확정 전 투자는 이르고, 캘리포니아 SB 27은 통과 여부가 불명확합니다. Nemotron 오픈 데이터는 '데이터 출처 투명성' 지표로만 지켜보세요.

### 다음 주 전망
- AI Hulud 변종과 GitHub 측 대응(토큰 무효화·설정 파일 스캔)이 다음 주 보안 뉴스의 중심이 될 가능성이 높고, "에이전트 샌드박스" 제품이 뒤따를 것입니다.
- OpenAI 수치에 대한 독립 재계산(한계 접근·모델별 분리·도구 호출 포함)이 HN·Qiita에서 나오면 '15일' 추정과 함께 비용 논쟁이 한 번 더 커질 것입니다.
- 연말 리포트 시즌에 맞춰 EU 조작 평가처럼 '설정까지 공개하는 평가'가 표준화되는 흐름이 이어지며, Anthropic 49만 설문의 공식 원문이 올라오면 산업별 온도차(예술계 −39%) 해설이 확산될 것입니다.
---
