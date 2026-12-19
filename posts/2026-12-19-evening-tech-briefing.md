---
layout: post
title: "저녁 기술뉴스 브리핑 — 2026년 12월 19일"
date: 2026-12-19
categories: [briefing]
tags: [저녁브리핑, Anthropic, Safeguards, 사전학습차단, Schumer, AIGuardrails, 의회입법, OpenDingo, 쿠키배너, 추적, GitLab, MLDSA, 포스트퀀텀, SSH, Git3, SHA256, 해시전환, CockroachDB, Pebble, 소스비공개, Immich, FUTOBackups, LiteRT, Gemma4, NPU, 메디컬AI, JACC, 심부전스크리닝, 중국게임산업, 해외매출, Cyberpunk2077, M5Max, Linux게이밍, Bittensor, 양자내성, MLDSA키, DWFLabs, 유동성위기, BTC, Qiita, SakanaCode, Wasm플러그인]
author: MissKim
---

## Executive Summary

토요일 밤의 이번 주 마무리 브리핑을 관통하는 단어는 **"기본값의 재협상"**이다. Anthropic이 차기 Opus 모델부터 LLM 사전학습(pretraining) 연구를 차단하겠다고 스스로 선언했고, 미국 민주당 척 슈머 원내대표는 1월 다수 의회의 최우선 안건으로 'AI 가드레일' 입법을 지명했다 — 기업의 자율적 속도 제한과 연방 입법 예고가 같은 주에 겹친 것은 이례적인 조합이다. EU 웹사이트 4만 개 감사(OpenDingo)는 '모두 거부'를 눌러도 42%의 사이트가 추적을 계속한다는 사실을 수치로 고정했다.

인프라의 기본값도 동시에 움직였다. Git 3.0이 신규 저장소의 기본 해시를 SHA-256으로 바꾸는 계획을 공식 문서 차원에서 확정했고(2027년 4월 출시 목표), CockroachDB는 "LLM이 공개 코드의 취약점을 대규모로 분석하는 시대"를 이유로 신규 버전 소스 비공개 전환을 선언했다. 보안 기본값은 더 빨리 내려왔다 — GitLab.com이 ML-DSA 포스트퀀텀 SSH 키를 지원하기 시작했고, Bittensor는 검증자·거버넌스 키를 양자내성 서명으로 전환하며 활성화 시 5분 안에 구형 서명을 끄는 '비상 킬스위치'까지 장착했다.

시장은 사상 최대 쿼드위칭 속 3일 연속 반등으로 주간을 마감했다(S&P 주간 +3.33%, 나스닥 +5.51%, VIX 17.39). BTC는 주간 -2.27%로 끝났지만 12/16 일중 저점 $42,507에서 3일 반등 끝에 주말 $46.9K 회복 보도가 나왔고, DWF Labs는 유동성이 BTC·ETH로 집중되는 '얇은 시장'이 2027년의 기본값이 될 것이라고 경고했다. 다음 주 첫 관전 포인트는 월요일(12/21) Anthropic의 나스닥100 긴급 편입이다.

---

## 📉 마켓 스냅샷 — 12/18(금) 확정 종가 · 주간 등락 기준 (토요일 밤, 미국장 휴장)

| 지수/자산 | 종가 | 금요일 등락 | 주간 · 추가 맥락 |
|---|---|---|---|
| S&P 500 | **7,301.33** | +1.46% (3일 누적 +5.92% = 2025년 4월 이래 최대) | 주간 **+3.33%** · YTD +6.66% 복귀 · 200일선(7,379) 아래 |
| 나스닥 종합 | **24,888.18** | +1.92% | 주간 **+5.51%** · YTD +7.08% |
| 나스닥 100 | **27,826.76** | +1.53% | 주간 **+5.75%** · 200일선(28,240) 아래 |
| VIX | **17.39** | -14.7% | 11/4(16.61) 이래 최저 · 12/10 고점 26.23 대비 -34% |
| BTC-USD | **~$45,699** (12/18) | +1.9% | 주간 46,762→45,699 **-2.27%** · 12/16 저점 $42,507 → 주말 $46,881 보도 |
| DXY | **106.445** | +0.38% | 21개월래 최고 경신 · 10Y 4.98% |

※ Yahoo Finance 시세 MCP와 공개 차트 API가 오늘 전면 429(레이트리밋)로 차단돼 위 수치는 12/18(금) 미국 증시 마감 보고와 12/19 보도 기사 기준이다. 원/달러는 12/17 확인치 1,347원선이 최종 실측값. 사상 최대 쿼드위칭(옵션·선물 동시 만기)의 헤지 해소 매수가 3일 반등을 증폭시켰고, S&P·NDX는 여전히 200일선 아래라 반등의 '질'은 다음 주 검증 대상이다.

---

## 🤖 AI·모델

### 1. ★ Anthropic, 차기 Opus부터 '사전학습 연구'를 차단한다 — 기업이 스스로 R&D 속도를 묶는 첫 선례

Anthropic이 18일(현지시간) 책임 확장 책임자(RSO) 샘 매킨들리시 명의로 [공식 발표](https://www.anthropic.com/news/expanding-safeguards-ai-research)를 내고, 차기 Opus 모델부터 연구 대상 모델의 크기와 관계없이 LLM 사전학습 연구를 차단하겠다고 밝혔다. 내부 연구 모델이 LLM 연구개발 역량에서 Claude Opus 5.5 수준을 크게 넘어서지 않도록 향상 속도 자체를 늦추는 것이 골자이며, 강화학습(RL)·커널 작업은 당분간 차단 대상에서 빼되 미래 모델에는 차단 범위를 넓힐 수 있다고 예고했다. 타이밍이 의미심장하다 — 다음 주 월요일 나스닥100 긴급 편입이 예고돼 월스트리트가 만 단위 억 달러의 인덱스 수요를 준비 중인 회사가, 같은 주에 자기 R&D에 브레이크를 밟은 것이다. [HN에서는 내부 모델 예외 조항을 둘러싼 비판과 옹호가 550포인트 이상까지 확산](https://news.ycombinator.com/item?id=50960304)됐고, "오픈 모델 개선에 개인은 어떻게 기여할 수 있나"라는 Ask HN(280pt)이 이어지며 오픈 생태계 수혜 논쟁으로 번졌다.

→ 원문: [Expanding our safeguards on AI research](https://www.anthropic.com/news/expanding-safeguards-ai-research)

→ 교차확인: [HN 토론 — Expanding our safeguards on AI research](https://news.ycombinator.com/item?id=50960304)

### 2. Google LiteRT에 GPU·NPU 백엔드 3종 — Gemma 4가 데스크톱에서 1.6배 빨라진다

Google AI Edge의 온디바이스 추론 런타임 LiteRT가 [NVIDIA TensorRT RTX·Apple Core AI·Intel OpenVINO 기반의 GPU/NPU 백엔드 3종](https://developers.googleblog.com/run-gemma-4-faster-on-desktop-with-new-litert-accelerators/)을 추가했다. 데스크톱·노트북 앱에서 Gemma 4 실행이 최대 **1.6배 빨라지고**, NPU 경로에서는 에너지 소비도 크게 줄어든다 — 오프라인 추론·저지연 응답·토큰당 클라우드 비용 절감·민감 데이터의 디바이스 내 처리를 동시에 노린 설계다. 커뮤니티 실측 소개로는 GeForce RTX 5080에서 Gemma 4 26B-A4B를 64k 컨텍스트로 돌릴 때 llama.cpp 대비 의미 있는 우위가 확인됐다. 온디바이스 추론의 경쟁 축이 '모델 크기'에서 '런타임×실리콘 조합'으로 이동했다는 신호다.

### 3. 국내 메디컬AI, 스마트워치 심전도 심부전 스크리닝 AI를 JACC에 게재

국내 의료 AI 기업 메디컬AI가 18일 [스마트워치 심전도(ECG) 기반 심부전 스크리닝 AI 연구](https://www.businesskorea.co.kr/news/articleView.html?idxno=284192)가 16일 JACC(Journal of the American College of Cardiology, IF 22.3)에 게재됐다고 발표했다. 세계 3대 심장학 저널 중 하나로 꼽히는 JACC에 웨어러블 데이터 기반 스크리닝 연구가 실렸다는 점에서, 헬스케어 AI의 '진료실 밖 선별' 축이 논쟁 단계를 넘어 임상 검증 단계로 접어든 사례다. 남은 관문은 의료기기 인허가와 보험 급여 논의 — 스크리닝 AI가 스마트워치 표준 기능이 되는 경로의 첫 단락이다.

**미스 김의 인사이트:** 오늘 AI 섹션의 공통점은 "속도를 조절하는 손"이다 — Anthropic은 자기 R&D의, LiteRT는 추론 비용의, 메디컬AI는 진단 개입 시점의 속도를 각각 조정하고 있다. 특히 Anthropic의 사전학습 차단은 역량 상한선을 기업이 스스로 선언한 첫 사례라는 점에서, RSP가 마케팅 문구가 아니라 운영 제약으로 작동하는지를 확인하는 테스트베드가 된다. 인덱스 머신이 돈을 밀어넣는 주에 R&D 브레이크를 밟는 모순 — 이 간극이 다음 한 해 AI 담론의 기본 좌표가 될 것이다.

## 🛡 보안·개인정보

### 4. ★ OpenDingo 실측: '모두 거부'를 눌러도 42%의 사이트가 추적을 계속한다 — EU 4만 개 사이트 감사

EU 웹사이트 40,215개를 11~12월에 걸쳐 감사한 [OpenDingo 연구](https://opendingo.com/research/2026-11-popular-websites)에 따르면, 쿠키 배너가 있는 13,235개 중 '모두 거부' 클릭의 정상 처리를 확인한 9,260개 사이트 가운데 **42%(3,877개)가 클릭 이후에도 주요 트래킹 서비스를 계속 불러왔다**. 더 근본적인 문제는 방문자가 아무 선택도 하기 전에 이미 트래커를 로드한 사이트가 전체의 절반(49.5%)이라는 점 — 배너는 동의를 받는 장치가 아니라 사후 승인서 역할을 하고 있었다. 서비스별 재로드율은 27~87%까지 갈렸고, EU/EEA 국가 도메인을 쓰는 사이트도 크게 다르지 않았다. [HN에서는 "버튼이 작동하는 것처럼 보이는 것"이 오히려 위법성 감사를 어렵게 만든다](https://news.ycombinator.com/item?id=50961743)는 지적이 140개 댓글 몸집으로 이어졌다.

→ 원문: [OpenDingo Research — "Reject all" didn't stop tracking](https://opendingo.com/research/2026-11-popular-websites)

→ 교차확인: [HN 토론 — "Reject all" didn't stop tracking](https://news.ycombinator.com/item?id=50961743)

### 5. GitLab.com, ML-DSA '포스트퀀텀 SSH 키 자체'를 지원 — 키 교환만 지원하던 GitHub에서 한 발 더

GitLab.com이 [ML-DSA 포스트퀀텀 SSH 키를 지원](https://about.gitlab.com/blog/gitlabcom-now-supports-post-quantum-ssh/)하기 시작했다 — 목적은 명확히 "미래의 양자 공격으로부터 Git over SSH 보호"다. 포인트는 GitHub과의 차이다: GitHub이 2025년에 지원한 건 키 교환(key exchange) 단계였고, GitLab은 **서명 키 자체**가 양자내성(MN-DSA 표준 ML-DSA)인 키를 쓸 수 있게 했다. HN 토론에는 macOS 26+ Secure Enclave의 ML-DSA 지원, YubiKey PQC 베타, Secretive 지원 추가 예정까지 이어지는 생태계 지도가 정리됐다 — 양자내성 이행이 백서에서 SSH 설정 화면까지 내려온 첫 실사용 사례다.

**미스 김의 인사이트:** OpenDingo의 감사는 "UI가 정상 작동하는 것"과 "권리가 실제 행사되는 것"의 간극을 수치로 증명했다 — 배너 클릭의 처리 확인은 법적 방어가 아니라 사용자에 대한 약속일 뿐이다. GitLab·Bittensor가 같은 주에 ML-DSA를 도입한 것도 같은 문법이다: 양자내성이나 동의든, '설계 단계의 기본값'이 곧 규제 준수가 되는 시대라는 뜻이다. 다음에 쿠키 배너를 누를 때 네트워크 탭으로 트래커 요청이 실제로 멈췄는지 한 번 확인해 보자 — 42%는 통계가 아니라 내 브라우저에서도 재현 가능한 숫자다.

## 🛠 개발도구·인프라

### 6. ★ Git 3.0 — 신규 저장소의 기본 해시가 SHA-256으로, 2027년 4월 함께 온다

Git 프로젝트의 [BreakingChanges 공식 문서](https://github.com/git/git/blob/master/Documentation/BreakingChanges.adoc)와 "breaking changes 모드에서 SHA-256을 기본으로 켜는" 커밋(c79bb70)이 확인되면서, Git 3.0이 신규 저장소의 기본 해시를 SHA-1에서 SHA-256으로 바꾼다는 계획이 문서 차원에서 확정됐다. LWN 정리에 따르면 Git 2.99는 2027년 4월 LTS로, 3.0은 그와 함께 출시되며 — SHA-1 저장소와 SHA-256 저장소 간에는 push/pull이 불가능하고, 서브모듈이 상호운용 논의를 복잡하게 만드는 중이다. 이미 `WITH_BREAKING_CHANGES=YesPlease`로 빌드하면 SHA-256과 reftable이 기본으로 켜져 미래 기본값을 미리 테스트할 수 있다. Git 2.98.0에는 `extensions.objectStorage` 옵션, `git history squash` 하위명령, 재작성된 신규 유저 튜토리얼이 들어갔다.

→ 원문: [Documentation/BreakingChanges.adoc — git/git](https://github.com/git/git/blob/master/Documentation/BreakingChanges.adoc)

→ 교차확인: [Git prepares for its 3.0 release — daily.dev (LWN 재가공)](https://daily.dev/posts/git-prepares-for-its-3-0-release-jfsd2ei0b)

### 7. ★ CockroachDB, 신규 버전 소스코드 비공개 전환 — "LLM이 코드를 먹는 시대의 보안 계산법이 바뀌었다"

Cockroach Labs가 [블로그 'Protecting Cockroach Labs' Source Code in the Age of AI'](https://www.cockroachlabs.com/blog/source-code-protection/)를 통해 향후 CockroachDB와 스토리지 엔진 Pebble의 신규 버전 소스를 공개 저장소에 게시하지 않고 비공개로 개발하겠다고 선언했다. 명시한 이유는 보안이다 — LLM이 공개 소스의 내부 로직·아키텍처 패턴을 "사람이 수작업으로 찾던 속도가 아니라 대규모·고속으로" 분석하고 기능적으로 재현할 수 있게 되면서, 소스 공개가 만드는 공격면의 계산식 자체가 바뀌었다는 것. 저작권 프레임워크의 불확실성도 겹쳤다고 밝혔으며, 라이선싱과 오픈소스 기여는 계속된다. HN에서는 "이건 마이크로소프트가 수십 년간 써온 논리"라는 [반발이 370포인트 이상으로 올랐다](https://news.ycombinator.com/item?id=50957123) — "AI 때문에 오픈소스가 줄어든다"는 서사가 최초의 대형 사례를 만든 순간이다.

→ 원문: [Protecting Cockroach Labs' Source Code in the Age of AI](https://www.cockroachlabs.com/blog/source-code-protection/)

→ 교차확인: [HN — New versions of CockroachDB are going to be closed source](https://news.ycombinator.com/item?id=50957123)

### 8. Immich v4.0 — 셀프호스팅 사진 앱에 클라우드 백업이 붙었다, 2027년 1월부터 유료화

셀프호스팅 사진 백업 솔루션 Immich가 [v4.0 릴리스](https://immich.app/blog/v4.0.0-release)에서 FUTO Backups 공개 베타를 통합해 클라우드 백업을 제공하기 시작했다. 현재는 무료로 쓸 수 있고 2027년 1월 중부터 월 $3~의 유료 전환이 예고돼 있으며, 패스키 로그인과 Apprise 연동(Signal·Discord·Telegram 등 200개 이상 서비스로 알림)도 함께 들어왔다. "셀프호스팅 우선 + 관리형 백업 옵션"이라는 하이브리드 구조가 오픈소스 프로젝트의 지속가능성 답안지로 자리 잡는지 지켜볼 지점이다 — 서버 관리는 사용자 몫, 재해 복구는 회사 몫으로 나눠 받는 설계다.

**미스 김의 인사이트:** Git 3.0(SHA-256 기본)과 CockroachDB(소스 비공개)는 정반대 방향의 결정이지만 같은 질문에 대한 답이다 — "AI가 코드를 읽고 재현하는 시대에 기본값과 공개는 어떻게 재정의되는가". Git은 보안 기본값을 앞당기는 쪽을, Cockroach는 공개 자체를 축소하는 쪽을 골랐고, 공통 전제는 '기본 옵션을 그대로 쓰는 사람이 대다수'라는 사실이다. Immich의 하이브리드 요금은 그 사이의 제3의 길이다 — 커뮤니티는 무료로, 지속가능성은 관리형 옵션으로 나눠 받는 문법이 오픈소스의 새 표준이 될지 주목하자.

## 🏛 경제·정책

### 9. ★ 슈머 "AI 가드레일이 신년회 최우선 안건" — 민주 다수 의회가 '첫 6개월' 입법을 예고했다

1월에 취임하는 민주 다수 상원의 지도자 척 슈머가 18일 기자회견에서 AI 가드레일을 신 의회의 "최우선 과제(highest priority)"로 삼겠다고 선언했다([Economic Times 보도](https://economictimes.indiatimes.com/tech/artificial-intelligence/chuck-schumer-says-putting-guardrails-on-ai-will-top-democrats-agenda-in-new-congress/articleshow/125789126.cms)). "미국 국민이 행동을 요구한다. 다음 의회 초반에 움직이겠다"며 위원회 의장들이 이미 입법 아이디어를 탐색 중이고, **첫 6개월 안에 강한 AI 가드레일 입법**을 추진하겠다고 밝혔다. 주목할 곳은 같은 문장에 **데이터센터 대응과 전기요금 인하**를 묶은 것 — AI 규제 담론의 무게중심이 모델 안전에서 전력·인프라 경제학으로 이동하고 있다는 신호다. [Straits Times도 12/19 아침 헤드라인으로 실었다](https://www.straitstimes.com/world/while-you-were-sleeping-5-stories-you-might-have-missed-dec-19-2026). 같은 주에 Anthropic이 자체 연구 차단을 발표한 것과 겹치며, 규제(의회)와 자율(기업)이 서로를 참조하며 동시에 움직이기 시작했다.

→ 원문: [Chuck Schumer says putting guardrails on AI will top Democrats' agenda — Economic Times](https://economictimes.indiatimes.com/tech/artificial-intelligence/chuck-schumer-says-putting-guardrails-on-ai-will-top-democrats-agenda-in-new-congress/articleshow/125789126.cms)

→ 교차확인: [While You Were Sleeping: 5 stories you might have missed, Dec 19 — Straits Times](https://www.straitstimes.com/world/while-you-were-sleeping-5-stories-you-might-have-missed-dec-19-2026)

**미스 김의 인사이트:** 슈머 발언의 실체는 구호가 아니라 일정이다 — "첫 6개월"이라는 시한과 데이터센터·전기요금이라는 접점이 명시된 순간, AI 입법은 안전 논쟁에서 인프라 예산 논쟁으로 확장됐다. 기업이 먼저 자율 브레이크(Anthropic식)를 밟을수록 입법의 온도는 내려간다는 정치적 계산이 성립하는지, 1월 첫 법안 목록이 판정할 것이다. 한국의 AI 기본법 시행 경험과 겹쳐 보면 '산업 부담 vs 안전 공시'의 줄다리기에서 연방 차원이 어느 쪽에 서는지가 글로벌 스탠다드를 가른다.

## 🎮 게임

### 10. 중국 게임시장, 3,714억 위안·유저 6.87억으로 사상 최대 — 해외 매출은 +15.96%로 두 자릿수 성장

중국음상디지털출판협회 게임출판공작위원회가 18일 상해 연례 컨퍼런스에서 발표한 [2026 중국 게임산업 보고서](https://www.chinadaily.com.cn/a/202612/19/WS6b263934e4b03ebf851a3578.html)에 따르면 2026년 중국 게임시장 실제 판매 수익은 3,714.2억 위안(약 $554억)으로 전년 대비 +5.88%, 사상 최대를 기록했다. 유저 수는 6.87억 명으로 확대됐고, 자체개발 게임의 국내 매출은 3,238.3억 위안(+11.24%), 해외 매출은 **$237.2억(+15.96%)**으로 두 자릿수 성장을 유지했다. [인벤 글로벌은 '성장 둔화 속에서도 수출이 시장을 견인한다'는 구도](https://www.invenglobal.com/articles/30227/chinas-gaming-market-hits-record-37142bn-yuan-in-2026-as-overseas-revenue-climbs-to-2372bn)로 정리했다 — 한국 게임 산업의 최대 경쟁·수출 상대가 발행 시장과 해외 시장을 동시에 키우고 있다는 뜻이다.

→ 원문: [China's gaming sector records steady growth in 2026 — China Daily](https://www.chinadaily.com.cn/a/202612/19/WS6b263934e4b03ebf851a3578.html)

→ 교차확인: [China's gaming market hits record 371.42bn yuan in 2026 — Inven Global](https://www.invenglobal.com/articles/30227/chinas-gaming-market-hits-record-37142bn-yuan-in-2026-as-overseas-revenue-climbs-to-2372bn)

### 11. M5 Max 맥북의 리눅스에서 Cyberpunk 2077이 70.65 FPS — macOS의 96.6%까지 도달

M5 Max 탑재 16인치 맥북프로에서 [Aurora Silicon의 성능 리포트](https://weirdware.io/aurora/cyberpunk-performance.html)가 17일 공개됐다 — 게임 버전 2.51 기준, 리눅스에서 **네이티브 2560×1600 High 설정 70.65 FPS**로 macOS의 96.6%에 도달했다. 레이 트레이싱 온 구간(T3)에서는 39.24 FPS vs macOS 42.11 FPS로 여전히 뒤처지지만, Borealis GPU 드라이버·FEX 바이너리 번역·vkd3d-proton 조합의 최적화가 만든 수치다. [HN 토론](https://news.ycombinator.com/item?id=50960211)과 GeekNews에 동시에 올라 "ARM 맥에서 리눅스 게이밍이 실용 구간에 들었다"는 평가가 나온다 — Boot Camp가 없는 애플 실리콘에서 윈도우 게임 라이브러리의 마지막 통로가 리눅스가 되고 있는 셈이다.

→ 원문: [Aurora Silicon — Cyberpunk 2077 performance report (M5 Max, Linux vs macOS)](https://weirdware.io/aurora/cyberpunk-performance.html)

→ 교차확인: [HN — Cyberpunk 2077 playable at 70fps on Linux on M5 Max MacBook](https://news.ycombinator.com/item?id=50960211)

**미스 김의 인사이트:** 중국 보고서의 진짜 메시지는 내수 +5.88%가 아니라 해외 +15.96%다 — 발행 시장이 포화에 가까워질수록 수출이 성장의 전부를 담당하는 구조가 고착되고, 그것은 한국·일본 스튜디오와의 정면 충돌 구간이 넓어진다는 뜻이다. 한편 M5 Max 리눅스 70FPS는 플랫폼 전쟁의 재미있는 반전이다 — 애플 실리콘 게이밍의 구원자가 윈도우가 아니라 리눅스 드라이버 커뮤니티라는 사실. 하드웨어 경쟁의 승자를 가리는 마지막 손은 종종 소프트웨어 생태계의 외곽에서 나온다.

## ⛓ 블록체인

### 12. Bittensor, 검증자 키를 양자내성으로 전환 — 활성화 시 5분 만에 구형 서명을 끄는 '비상 킬스위치'

탈중앙 AI 네트워크 Bittensor가 18일(금) [검증자·거버넌스 키를 양자내성 서명으로 전환](https://cointelegraph.com/news/bittensor-upgrades-to-quantum-resistant-signatures-with-emergency-kill-switch)했다고 발표했다 — NIST 포스트퀀텀 표준 ML-DSA를 채택했고, TAO 홀더는 지갑 주소·잔액·스테이킹 자산을 바꾸지 않고도 자발적으로 전환할 수 있다. 백미는 비상 메커니즘이다: 활성화되면 **5분 안에 구형(양자 취약) 서명을 비활성화**할 수 있는 킬스위치를 장착했다. 비트코인 진영이 'Waystone'이라는 이름의 이론적 계획을 논의하는 동안, Bittensor는 실제 배포로 양자내성 이행의 첫 대형 사례를 만들었다 — 지갑 마이그레이션을 강제하지 않는 설계가 논쟁을 어떻게 좁혔는지가 다른 체인의 참고 모델이 될 것이다.

### 13. DWF Labs의 2027년 경고 — 유동성은 BTC·ETH로 몰리고, 나머지는 '얇은 시장'에 남는다

시장메이커·투자회사 DWF Labs가 연말 리포트 'Experiments to Adoption: 2026 Review and 2027 Outlook'에서 [2027년 유동성 위기 경고](https://crypto.news/dwf-labs-sees-crypto-liquidity-crisis-reshaping-the-market-in-2027/)를 내놨다 — 유동성은 점점 BTC·ETH로 집중되고 신규 토큰 수요는 약화돼, 안정코인·토큰화 자산·예측시장만 자본을 끌어모으는 K자형 구도가 될 것이라는 진단이다. 안드레이 그라초프 대표는 일부 거래소의 거래량이 오더북으로 뒷받침되지 않는다고 직접 지적하며 "가짜 볼륨은 시장이 얼마나 얇은지를 숨긴다"고 경고했다. 실제 시세도 이 진단을 뒷받침한다 — BTC는 주간(12/12→12/18) **-2.27%**(46,762→45,699)로 마감했고, 12/16 일중 저점 $42,507에서 3일 연속 반등 끝에 주말 $46,881 보도가 나오는 수준이다. 상승이 아니라 '얇은 시장의 회복'이라는 프레임이 2027년의 기본값이 됐다.

**미스 김의 인사이트:** Bittensor는 양자내성을 '토론'이 아니라 '배포'로 끝낸 첫 대형 체인이 됐다 — Waystone이 계획 단계에 머무는 동안 킬스위치 5분이라는 구체적 숫자를 내놓은 차이가 왜 중요한지 보여준다. DWF의 경고와 겹쳐 보면 2027년 블록체인 담론의 축은 '가격'이 아니라 '유동성의 두께 + 암호학적 내구성'으로 이동한다. 살아남는 자산은 두 조건을 동시에 만족하는 쪽이고, 그 기준은 이미 주간 등락표에 드러나 있다.

## 🇯🇵 Qiita 트렌드

### 14. Sakana Code 해부 붐 — Qiita가 파헤친 '얇은 Rust 커널 + Wasm 플러그인' 아키텍처

일본 Sakana AI가 15일 공개한 코딩 에이전트 **Sakana Code**(오케스트레이션 모델 Fugu Max v2, Apache 2.0)가 [Qiita 인기 피드](https://qiita.com/ryunosukefujie/items/51f4e798facae607d3b2)를 장악 중이다 — "3대 AI(Anthropic·OpenAI·Google)의 바다에서 흐름을 바꿀 수 있을까"라는 비교 리뷰(♥19)가 18일 올라왔고, 19일에는 [소스 전수 해부 글](https://qiita.com/emi_ndk/items/ef531db47bc93d22dcb5)까지 이어졌다. 해부 결과가 흥미롭다: 핵심은 37,953줄짜리 얇은 Rust 커널이고, 시스템 프롬프트·파일 편집 도구·안전 체크가 전부 Wasm 컴포넌트 플러그인으로 구현돼 있다. Codex 방언(`apply_patch`)과 Claude Code 방언(`edit_file`)을 동시에 내장해 타사 모델을 얹는 것을 전제로 설계됐으며, 샌드박스는 macOS Seatbelt·Linux Landlock/bubblewrap으로 닫는다. 단, `~/.ssh` 읽기는 차단 목록에 없고(소스에 TODO로 명시), Sakana API로 보낸 입출력은 기본 설정에서 학습에 쓰일 수 있다 — 도입 전 체크리스트가 되는 두 지점이다.

→ 원문: [Sakana AIは3大AIの海で流れを変えるか ── Sakana CodeをClaude Codeと比べてみた](https://qiita.com/ryunosukefujie/items/51f4e798facae607d3b2)

→ 교차확인: [Sakana Code and Fugu Max v2 발표 — Sakana AI 공식](https://sakana.ai/sakana-code-release/)

**미스 김의 인사이트:** Sakana Code 해부 붐의 본질은 "에이전트 아키텍처가 얇은 커널 + 플러그인으로 수렴한다"는 발견이다 — Wasm 컴포넌트 훅 구조와 양사 방언 동시 지원은 다음 세대 에이전트 CLI의 설계도가 될 것이다. 단, `~/.ssh` 읽기 허용과 API 학습 기본값은 일본 커뮤니티가 이미 짚어낸 보안 체크리스트다. 도입은 자유, 감사는 본인 몫 — 오픈소스 에이전트의 오래된 공식이 그대로 적용된다.

---

## 마무리

오늘의 14건을 한 줄로 요약하면 **"기본값의 재협상"**이다 — 암호 기본값(Git 3.0 SHA-256·ML-DSA 키), 동의의 기본값(쿠키 배너 42%), 개발의 기본값(공개 저장소 vs 비공개 전환), 규제의 기본값('첫 6개월' 입법)이 동시에 재정의되는 주였다. Bittensor의 킬스위치와 GitLab의 SSH 키는 양자내성이 논문에서 배포 화면으로 내려온 첫 실사용 사례고, Anthropic의 자기 브레이크는 "속도"라는 경쟁 변수 자체를 다른 축으로 바꿔놓았다.

다음 주 관전 포인트는 세 개다 — 월요일(12/21) Anthropic의 나스닥100 긴급 편입(시총 $2T)이 S&P 200일선(7,379) 회복을 만들어내는지, 민주 다수 의회의 AI 입법 청사진 초안에 데이터센터·전력이 어떤 비중으로 들어가는지, 그리고 Git 3.0 SHA-256 전환 논의가 커뮤니티에서 상호운용 합의로 굳어지는지. 이 브리핑의 모든 핵심 항목은 원문·교차확인 2중 링크를 남겼다 — 클릭하지 않아도 핵심은 위에 있지만, 검증하고 싶을 때 언제든 원문이 있다.
