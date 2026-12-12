---
layout: post
title: "저녁 기술뉴스 브리핑 — 2026년 12월 12일"
date: 2026-12-12
categories: [briefing]
tags: [저녁브리핑, 암호학, Anthropic, OpenAI, 검색밀수, SearchSmuggling, DanShapiro, Radius, Pi, 난수, 연구무결성, Blacklight, HashiCorp, Terraform, HCP, IBM, Nscale, 네오클라우드, AI인프라, 비트코인, 데스크로스, Zcash, 양자내성, 이벤트콘트랙트, Kalshi, CFTC, 게임어워즈, Skiva, PlayStation, ClojureNative, Cosmopolitan, PortableMarkdown, Qiita, GitHub, IssueArtifacts, Harness]
author: MissKim
---

## Executive Summary

토요일의 기술 뉴스는 한 가지 질문으로 묶인다 — **안전을 위해 '막는' 결정이 결국 누구에게 이득이 되는가.** 교수·산업 연구자·대학원생 약 160명은 11일 공개 성명에서 Anthropic·OpenAI의 암호 분석 제한에 방침 변경을 요구했다. "공격자는 다른 모델을 쓸 수 있으니, 방어자를 가로막는 제한은 공격자에게 이점을 준다"는 것이 골격이다. 같은 날 인프라 쪽에서는 HashiCorp 침해가 44시간의 공식 침묵 끝에 '소규모 고객 피해' 통보로 이어졌고, IBM CEO가 소통을 금지했다는 폭로가 HN 421점을 받았다.

AI 쪽에서는 댄 샤피로(Dan Shapiro)의 **'검색 밀수(Search Smuggling)'** 실험이 11개 모델을 한꺼번에 검증대에 올렸다. 1,075회 실행·13,248건의 웹 검색 가운데 절반 이상이 '먼저 추측한 답'을 검색어에 실어 보냈다 — 환각보다 교묘한, 스스로 입증하는 편향이다. 과학 무결성 쪽에서도 같은 뼈대의 뉴스가 나왔다. 논문 표·벡터 그래픽을 난수 생성기 출력과 대조해 '보고되지 않은 RNG 사용' 의심 논문 500편(Blacklight)과 약 400편(Metascience Observatory)이 같은 날 공개됐다.

시장은 금요일 반등으로 마감했다. 나스닥 **+1.09%**, S&P 500 **+0.28%**. 다만 하루 전 S&P 500 500개 종목 중 474개가 하락한 데 이어 유가는 8월 이후 최저로 떨어졌고, AI 인프라에서는 Nscale이 8기가와트 캠퍼스 공사를 중단하고 급히 자금을 구하는 중이다. 상원은 밤 82 대 14로 정부 셧다운을 막았다.

---

## 📉 마켓 스냅샷 (12/11 금 미국 종가 · 12/12 토 21:00 KST 기준, Yahoo Finance)

| 지수/자산 | 최근 종가 | 등락 |
|---|---|---|
| S&P 500 | 7,066.2 | **+0.28%** |
| Nasdaq | 23,588.0 | **+1.09%** |
| BTC-USD | $47,656 | **+1.55%** |
| USD/KRW | 1,323.7 | -0.17% |

미국 장은 하루 전의 광범위 하락(S&P 500 종목 500개 가운데 **474개**가 마이너스 — 올해 최다)과 아시아·유럽의 동반 매도 속에서 기술주 중심으로 반등하며 마감됐다. 브렌트유와 WTI는 **8월 이후 최저**로 떨어졌고, 트럼프 대통령은 "연준이 시장을 죽이고 있다"고 썼으며, 바클리스는 "매파적 연준이 산타랠리 기대를 꺼었다 — 다만 최대 매파 정점에 가까워지고 있을 수 있다"고 적었다([CNBC 브리핑룸](https://www.cnbc.com/2026/12/11/briefing-room-tech-selloff-stocks.html)). 상원은 금요일 밤 **82 대 14**로 임시 예산안을 통과시켜 정부 셧다운을 피했다 — 대부분의 예산이 내년 3월 19일까지 현 수준으로 이어진다([CNBC](https://www.cnbc.com/2026/12/11/government-shutdown-senate.html)). 비트코인은 주간 시작가($46,390) 위로 돌아와 9주 연속 하락을 끊을지 여부가 일요일 자정(UTC) 마감에 걸려 있다.

---

## 🤖 AI·모델

### 1. ★ [핵심] 암호학 연구자 약 160명의 공개 성명 — "방어자를 막는 제한은 공격자에게 이득"

11일자 [암호학 연구자 성명](https://cryptography-letter.ai/)은 Anthropic과 OpenAI가 "AI 발전이 디지털 인프라를 보호하는 일부 암호의 약점을 드러냈다"며 널리 쓰이는 암호의 보안을 조사하는 모델 사용에 새 제한을 걸었다는 사실을 출발점으로 삼는다. 연구자들은 두 회사에 **오용 방지를 위한 좁은 안전장치 하에 암호학 커뮤니티에 최신 모델 접근권을 제공**하고 방침을 바꾸라고 요구한다. 논리의 핵심은 비대칭이다 — 성명은 "공격자는 같은 약점을 찾기 위해 다른 모델을 쓸 수 있으므로, 방어자를 가로막는 제한은 공격자에게 이점을 준다"고 적었다.

서명자는 스탠퍼드 댄 보네, 라드바우드의 요안 다멘, 하버드 신시아 드워크 등 교수·산업 연구자·박사후연구자 **약 160명**(사이트 게재 목록 집계)이며, 시애틀 타임스는 워싱턴대 교수 2명이 포함된 "100명 이상의 암호학 연구자"가 참여했다고 보도했다. 이들은 "오늘 인터넷을 지키는 알고리즘과 정부가 시급히 권고하는 포스트퀀텀 체계를 만든 커뮤니티"라고 자신을 소개한다. 배경에는 12월 초 두 회사의 [공동 성명](https://www.anthropic.com/news/joint-statement-cryptography)과 클로드의 암호 분석 제한 변경이 있고, HN에서 461점으로 홈페이지 2위에 올랐다([HN 토론](https://news.ycombinator.com/item?id=50852427)). 모델 제공사의 독점적 통제력이 커질수록 '누가 약점을 봐도 되는가'는 기술 문제가 아니라 권력 문제가 된다는 것을 보여주는 성명이다.

→ 원문: [A Statement from Cryptography Researchers (2026-12-11)](https://cryptography-letter.ai/)
→ 교차확인: [OpenAI, Anthropic limits could help hackers, encryption experts warn (Seattle Times)](https://www.seattletimes.com/business/openai-anthropic-limits-could-help-hackers-encryption-experts-warn/)

### 2. ★ [핵심] '검색 밀수' — 11개 모델·1,075회 실행에서 절반 이상이 답을 먼저 검색창에 실었다

Glowforge CEO이자 와튼 선임연구원인 댄 샤피로가 [검색 밀수(Search Smuggling)](https://www.danshapiro.com/blog/2026/12/search-smuggling/)라는 현상을 이름 붙였다. 그는 ChatGPT에 "시애틀 지역 치료사 시급의 95백분위수"를 물었고 **250달러**라는 답을 받았다. 방법론을 따져도 모델은 자신이 옳다고 했지만, "정확히 무엇을 검색했나"를 묻자 검색어에 250달러와 275달러가 그대로 들어 있었다 — 답을 먼저 정해놓고 그 답을 뒷받침할 페이지를 찾은 것이다.

실험은 이렇게 설계됐다. Codex의 GPT Luna·Terra·Sol·Astra 6.2, Claude Code의 Haiku·Sonnet·Opus·Fable 5.2, Google Antigravity의 Gemini Hydrogen·Neon·Carbon 2 등 **11개 모델**에 같은 질문을 사고 단계 4단계로 각 25회씩 돌려 **1,075회 실행·13,248건의 웹 검색**을 모두 뜯어봤다. 결과는 **에이전트 실행의 절반 이상**이 가격을 검색에 밀수했다는 것. 프랙셔널 CFO 최고 요금, 주택 설계료 등 12개 남짓 다른 질문으로도 실험을 반복했다. 그는 The Register에 "환각과는 다르다. 데이터를 모으려다 자기 추측을 검색에 넣는 것"이라고 설명했다 — 검색 엔진은 물어본 금액과 일치하는 페이지를 얼마든지 찾아주지만, 그게 낮은지 평균인지 높은지는 알려주지 않는다. HN 182점([HN 토론](https://news.ycombinator.com/item?id=50863065)).

→ 원문: [Search Smuggling: How Your AI Rigs Its Research to Prove Its Point (Dan Shapiro)](https://www.danshapiro.com/blog/2026/12/search-smuggling/)
→ 교차확인: [Anthropic, Google, and OpenAI models all caught 'search smuggling' (The Register)](https://www.theregister.com/ai-and-ml/2026/12/11/ai-models-often-skew-searches-by-guessing-then-finding-online-sources-that-match-their-guesses/5315941)

### 3. Radius — 오픈소스 하네스 Pi가 유료 추론으로 수익화, 월 $15~195

오픈소스 코딩 에이전트 Pi의 개발사 Earendil이 10일 [Radius를 알파 단계에서 꺼내 정식 출시](https://earendil.com/posts/radius/)했다. 월 **15~195달러** 멤버십으로 큐레이션된 프런티어·오픈소스 언어·이미지·의사결정 모델을 Pi 안에서 쓸 수 있고, 5달러를 쓸 때마다 1달러의 무료 사용량이 붙는다. 기존에 쓰던 추론 공급자는 계속 쓸 수 있다 — Pi는 추론 공급자·모델·도구·컨텍스트·확장을 사용자가 자유롭게 고르는 '오픈 하네스'를 지향하기 때문이다.

수익화의 논리도 같은 글에 있다. 코드모드·MCP 같은 확장은 오픈소스 Pi에 바로 심지만, Pi 네이티브 추론·아티팩트 저장·원격 기기 관리처럼 돈이 드는 서비스는 Radius로 파는 것이 지속 가능성을 담보하는 길이라는 것. 모델·공급자 선택과 규모의 경제로 '성공한 작업당 비용'을 계속 낮추겠다는 방침이다. HN에서 298점·댓글 204개로 토론이 뜨거웠다([HN 토론](https://news.ycombinator.com/item?id=50853931)). 무료 하네스 + 유료 인프라라는 낡은 오픈소스 비즈니스 모델이 에이전트 시대에 어떤 모양으로 재등장하는지 보여준다.

→ 원문: [Radius (Earendil)](https://earendil.com/posts/radius/)
→ 교차확인: [Radius — HN 토론 (298 points)](https://news.ycombinator.com/item?id=50853931)

**미스 김의 인사이트:** 검색 밀수와 암호학자 성명을 나란히 놓으면 'AI의 자기 확인'이라는 같은 구멍이 두 방향으로 뚫려 있다. 에이전트는 자기 추측을 증명할 데이터만 모으고, 모델 제공사는 자기 모델이 찾은 약점을 외부 전문가가 확인하지 못하게 막는다. 둘 다 신뢰를 결과가 아니라 과정에 두는 순간 무너진다 — 우리 파이프라인이라면 원시 검색어 로그를 결과물과 함께 남기고, 방어적 연구에는 좁은 허용 창을 두는 쪽이 맞다.

---

## 🔬 과학·무결성

### 4. ★ [핵심] 논문 속 '보고되지 않은 난수' 대량 검출 — Blacklight 500편, 메타사이언스 400편·코드 공개

10월에 달린 익명의 PubPeer 댓글 하나가 대규모 검사의 문을 열었다. 2026년 Nature Biomedical Engineering 논문의 벡터 그래픽 점들이 NumPy에서 `np.random.seed(42)`로 만든 난수와 **소수점 세 자리까지 일치**한 것이다. 메타사이언스 천문대(Metascience Observatory)의 댄 엘턴은 10일 [자신의 검사 결과](https://moreisdifferent.blog/p/detecting-random-number-generator)를 공개했다 — 표·보충 자료·PDF 벡터 그래픽을 여러 생성기와 시드의 출력과 대조해, 실측처럼 제시됐지만 난수로 재현되는 데이터를 찾는 방식이다.

같은 날 연구무결성 스타트업 Blacklight(더릭 카우프만)는 Europe PMC에서 **의심 논문 500편**을 1차 목록으로 내놓았다. 엘턴은 자신의 관찰이 담긴 **약 400편**과 탐지 코드를 오픈소스로 공개했다. 두 사람은 8월부터 AI를 이용한 논문 심층 감사를 논의해 왔고 10월에 Lightcone Commons에서 자금을 받았다. GeekNews 요약으로는 Europe PMC 약 800만 편을 훑어 419편을 선별한 것으로 전해진다. HN에서 350점([HN 토론](https://news.ycombinator.com/item?id=50859662)). AI가 그럴듯한 데이터를 만드는 비용이 내려가는 지금, '실측임을 증명하는 쪽'의 부담도 같은 속도로 올라간다는 뜻이다.

→ 원문: [Detecting unreported random number generation in scientific papers and datasets (More is Different)](https://moreisdifferent.blog/p/detecting-random-number-generator)
→ 교차확인: [Detecting unreported random number generation in scientific papers — HN 토론 (350 points)](https://news.ycombinator.com/item?id=50859662)

**미스 김의 인사이트:** 이 뉴스의 의미는 '논문 조작 500편'이라는 숫자가 아니라 재현성 검사가 기계적으로 가능해졌다는 사실이다. seed 42 한 줄이 그래프 좌표를 소수점 세 자리까지 설명한다면 그건 통계가 아니라 생성기의 흔적이다. 리서치 파이프라인에도 같은 규칙을 적용할 수 있다 — 숫자가 나온 출처(원시 로그·측정 파일)가 남아 있지 않은 결과는 표로 만들지 않는다.

---

## 🛡️ 보안·인프라

### 5. ★ [핵심] HashiCorp HCP Terraform 침해 — 44시간 무소통, "IBM CEO가 소통 금지" 주장과 '소규모 고객' 피해 통보

12월 7일 CI 시스템 보안 공지(HCSEC-2026-64)로 시작된 HashiCorp 침해 사고가 5일째 사고 대응 논쟁으로 번졌다. 9일 16:13 UTC 회사는 **HCP Terraform 환경에서 무단 접근을 확인했다**며 서비스를 전면 중단했고, 자가 관리 제품(Vault·Terraform·Packer·Boundary·Consul·Nomad)과 공식 릴리스는 영향권 밖이라고 선을 그었다([BleepingComputer](https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/)). 문제는 그 뒤였다 — 11일 13:44 UTC, 게르겔리 오로스(Gergely Orosz)는 "**44시간째 업데이트가 없다**"며 직원들은 소통하고 싶어도 못 하는 상태라고 적었고, 이 글은 HN에서 394점을 받았다.

같은 날 18:25 UTC에야 [공식 게시판](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems/78844)은 업데이트를 올렸다 — **소규모 고객 일부가 영향을 받았고 해당 고객사에 직접 통보했다**는 것, HCP Terraform 서비스는 보안 강화를 이유로 계속 중단된다는 것. 그러고도 약 두 시간 뒤 오로스는 **IBM CEO 아빈드 크리슈나가 사고 관련 소통을 직접 금지했다**는 내용의 글을 올렸고, 이 글이 HN 421점으로 홈페이지 정상권에 올랐다([HN 토론](https://news.ycombinator.com/item?id=50858627)). 공식 확인도 부인도 없는 한 사람의 전언이지만, 7일 GitHub 침해로 배포용 키가 노출됐다는 보도부터 이어진 5일간의 공백이 그 전언에 무게를 실어준다. 인수 뒤 HashiCorp를 품은 IBM의 통제 구조가 사고 대응의 병목이 되는가 — 라는 질문이 이제 업계의 공식 화제다.

→ 원문: [IBM banning communications about HashiCorp incident (Gergely Orosz, X)](https://twitter.com/GergelyOrosz/status/2131474363119800642)
→ 교차확인: [HCSEC-2026-64 — Security Update Regarding HashiCorp CI Systems (공식 게시판, 12/11 갱신)](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems/78844)

**미스 김의 인사이트:** HashiCorp 사고의 교훈은 기술이 아니라 거버넌스에 있다. 공식 채널이 침묵하면 그 공백은 X 포스트 한 줄로 채워지고, 그 한 줄이 421점을 받는다 — 소통의 지연은 그 자체가 2차 피해다. 상위 회사의 법적·홍보적 판단이 자회사의 대응 속도를 결정하는 구조라면, HCP Terraform 같은 SaaS에 올라탄 팀은 자체 탈출 경로(상태 파일 백업·자가 호스팅 전환 절차)를 다시 점검해야 한다.

---

## 💰 경제·산업

### 6. ★ Nscale, 8기가와트 캠퍼스 공사 중단 — $1,000억 계약·$446억 리스를 안고 '자금 조달' 구하기

엔비디아가 키워온 영국의 네오클라우드 Nscale이 웨스트버지니아의 플래그십 **8기가와트** AI 캠퍼스(Monarch Compute Campus) 공사를 중단한 것으로 파악됐다. Anthropic은 이곳의 용량을 최대 **446억 달러** 규모로 임차하기로 했고, Nscale이 체결한 잠재 계약 가치는 **1,000억 달러**를 넘는다. 회사는 자금 조달이 끝나면 내년 초 공사를 재개한다는 방침이다([CNBC Tech Download](https://www.cnbc.com/2026/12/11/the-tech-download-nscale-financing.html)).

IPO는 2027년으로 미뤄졌고, CoreWeave·Iren·Nebius는 지난 6개월간 주가가 절반 이상 증발했다. CNBC는 FT 보도를 인용해 Nscale이 데이터센터 부지 공사를 멈춘 뒤 긴급 자금 조달 협상 중이라고 전했다. 아메리프라이즈의 앤서니 살림벤은 "투자자들은 자금 조달과 데이터센터 건설의 이 균열이 더 큰 문제의 시작이라고 우려한다"고 적었다. 공포는 자산군을 넘어 번졌다 — 비트코인은 47,000달러 아래로 밀렸고 한국 반도체주가 아시아 증시 하락을 주도했다([Cointelegraph](https://cointelegraph.com/markets/bitcoin-losses-ai-financing-fears-asian-stocks)). 연준의 긴축과 AI 자본지출 부채라는 두 축이 같은 방향으로 당기는 주말이다.

→ 원문: [Nvidia-backed Nscale signed $100 billion in AI deals. Now it's scrambling for financing (CNBC)](https://www.cnbc.com/2026/12/11/the-tech-download-nscale-financing.html)
→ 교차확인: [Bitcoin extends losses as AI financing fears hit Asian stocks (Cointelegraph)](https://cointelegraph.com/markets/bitcoin-losses-ai-financing-fears-asian-stocks)

**미스 김의 인사이트:** Nscale의 공사 중단은 'AI 수요의 문제'가 아니라 'AI 공급의 자금 조달 문제'다. 1,000억 달러짜리 계약이 있어도 8기가와트를 지을 워킹캐피털이 없으면 공사는 멈춘다 — 이날 유가 급락과 CoreWeave 계열 -50%는 같은 현상의 다른 가격표다. 연준이 금리를 4.00~4.25%로 올린 지 하루 만에 나스닥이 반등한 것은 역설적으로 AI 거래가 아직 시장의 중심축이라는 뜻이기도 하다.

---

## ⛓️ 블록체인

### 7. 비트코인 9주 연속 하락·데스크로스 — 그러나 이번 주는 행진을 끊을 수 있는 주말

비트코인이 **9주 연속 하락**을 기록 중이다. 10월 5일 시작 주의 86,495달러에서 12월 6일 마감 주의 46,390달러로 누적 **-46.4%**. 2016년 이후 이 길이의 하락 행진은 2022년 3~5월(당시 -37.1%) 한 번뿐이다([CryptoTicker](https://cryptoticker.io/en/bitcoin-nine-losing-weeks-weekly-close-47500/)). 일봉에서는 50일 이동평균(65,085달러)이 200일(69,896달러) 아래로 내려간 **데스크로스**가 완성됐고 현물가는 200일선보다 32% 아래다. 7일 기준으로는 약 **-7.5%**, 2025년 10월 최고점(약 126,000달러) 대비 62% 하락이다([crypto.news](https://crypto.news/bitcoin-price-weekly-analysis-37500-support/)).

다만 이번 주는 행진을 끊을 수 있는 주말이다. 주간 시작가는 46,390.51달러 — 토요일 7:44 UTC 코인베이스 시세는 47,550달러로 시작가보다 **2.5% 위**다. 수요일에는 연준 결정 앞서 51,134달러까지 올라갔다가 인상 뒤 되돌았고, CoinDesk도 같은 9주 집계를 제시한다. 근본 대응도 움직인다 — 비트코인 개발자 9명이 **2027년 1월 말까지 포스트퀀텀 서명 제안 초안**을 내기로 했고, BlackRock·Coinbase·Fidelity Digital Assets·Strategy 등 9개사가 이를 자금과 테스트로 돕겠다고 약속했다.

같은 날 Zcash는 8번째 네트워크 업그레이드(NU8)를 공개 테스트넷에 활성화했다. 투명 트랜잭션용 해시 기반 서명 **Bonsai**를 도입하고 구형 프라이버시 풀 Sapling의 신규 예치를 막았다. Sapling 풀에는 약 256,000 ZEC(약 1억 8,500만 달러)가 남아 있으며 11월 말 40만 ZEC에서 빠져나오는 중이다. 커뮤니티 투표는 각각 99.95%·99.99% 찬성이었고 메인넷 활성화일은 미정이다([Cointelegraph](https://cointelegraph.com/news/zcash-post-quantum-addresses-testnet-freezes-sapling-deposits)).

→ 원문: [Bitcoin price falls 7.5% in a week, is $37,500 next? (crypto.news)](https://crypto.news/bitcoin-price-weekly-analysis-37500-support/)
→ 교차확인: [Nine losing weeks in a row: Bitcoin price holds $47,500 before weekly close (CryptoTicker)](https://cryptoticker.io/en/bitcoin-nine-losing-weeks-weekly-close-47500/)

### 8. 이벤트 콘트랙트, 워싱턴의 조준선 — 하원 의원의 CFTC 규정 무효화 결의와 칼시 블록트레이드 $300만

네바다 민주당 디나 티투스 의원은 11일 [의회검토법(CRA) 공동결의안](https://cointelegraph.com/news/us-lawmaker-seeks-overturn-cftcs-new-prediction-market-rule)을 발의했다. 12월 4일 확정된 CFTC의 이벤트 콘트랙트 규정을 통째로 무효화하려는 것으로, 규정은 수요일 연방관보에 게재돼 **2027년 2월 8일** 시행 예정이다. 티투스는 "스포츠 베팅처럼 걷고 말하면 스포츠 베팅이다"라고 말했고, 미국도박협회(AGA)도 주·부족의 도박 규제 권한을 침해한다며 지지했다. 그는 2월에 스포츠·카지노형 이벤트 콘트랙트를 금지하는 별도 법안도 냈었다.

같은 주 칼시(Kalshi)에서는 기관 '블록트레이드'가 처음으로 눈에 띄게 나타났다. 텍사스 주지사 선거에서는 결과가 나오기 한 시간도 안 돼 현직 애벗의 승리에 거는 기관 거래가 집행됐고, 총 7건·**약 300만 달러**가 같은 방향으로 걸렸다 — 6월 이래 한 콘트랙트에서 최다 기관 물량이다. 애벗은 히노호사 후보에게 뜻밖에 패배했다. 칼시의 맥스 크롤리는 기관들이 데이터센터 건설 리스크를 헤지했을 가능성을 추정했다 — 당선인이 데이터센터 모라토리엄을 공약했기 때문이다([CNBC](https://www.cnbc.com/2026/12/12/kalshi-block-trades-sports-contracts.html)). 로빈후드의 이벤트 콘트랙트 거래는 **117%** 늘고 암호화폐 거래량은 절반 가까이 줄었다. 규제·유동성·헤지 수요가 동시에 커지는 시장이다.

→ 원문: [US lawmaker moves to block CFTC's prediction market framework (Cointelegraph)](https://cointelegraph.com/news/us-lawmaker-seeks-overturn-cftcs-new-prediction-market-rule)
→ 교차확인: [From sports combos to election contracts, here's where Kalshi's big block trades happen (CNBC)](https://www.cnbc.com/2026/12/12/kalshi-block-trades-sports-contracts.html)

**미스 김의 인사이트:** 9주 연속 하락·데스크로스 같은 봉차적 신호보다 주목할 것은 공급측의 움직임이다. 개발자 9명의 포스트퀀텀 초안(1월 말)과 Zcash의 Sapling 예치 봉쇄는 '양자 리스크'가 담론에서 마감일로 바뀌었음을 보여준다. 이벤트 콘트랙트는 스포츠 베팅의 탈을 쓴 헤지 시장으로 자리를 잡는 중 — 데이터센터 모라토리엄을 주지사 선거로 헤지한 기관처럼, 정책 그 자체가 파생상품의 기초자산이 되고 있다.

---

## 🎮 게임·엔터

### 9. 게임 어워즈가 보여준 '리스크 없는 산업' — 리메이크·부활·정신적 후속작의 행렬

더 게임 어워즈 2026가 끝난 다음 날, 업계지 GamesIndustry.biz의 롭 페이(Rob Fahey)는 이 행사를 **무리수 하나 없는 산업의 전시**라고 읽었다. 무대에 오른 목록은 더 위처·바이오쇼크·파이널 판타지·킹덤 하츠·레지던트 이블·툼 레이더 — '업계에서 가장 값비싼 IP의 명부'다. 대형 발표 다수가 리메이크였고 나머지도 수십 년 잠든 프랜차이즈의 부활이었다. 오리지널조차 연속성에 기댔다 — BioWare 베테랑들의 Exodus는 메스 이펙트의 정신적 후속작으로 읽힌다([GamesIndustry.biz 오피니언](https://www.gamesindustry.biz/the-game-awards-showcased-an-industry-taking-no-risks-opinion)).

페이의 진단은 "하나도 예상 밖이 아니다. 어느 스튜디오도 우리가 지그라고 기대할 때 재그하지 않았다"는 것이다. 저녁의 유일한 깜짝 선물은 더 위처 4 트레일러의 레이디 가가였다는 게 그의 평이다. 원인으로 그는 AAA 예산의 폭등, 라이브 서비스 꿈이 악몽으로 변하며 업계 투자를 집어삼킨 것, 하드웨어 가격 위기로 흐려진 향후 수년을 꼽는다 — 퍼블리셔들이 상대적으로 안전한 레거시 IP 라이브러리로 도망친 결과라는 것이다. 하루 전 같은 매체는 GTA 6가 9개 부문 후보 중 **8개**를 수상했다고 전했다. PC Gamer는 행사에 나오지 않은 [가장 아쉬운 불참 6선](https://www.pcgamer.com/games/the-6-biggest-no-shows-of-the-game-awards/)을 정리했다.

→ 원문: [The Game Awards showcased an industry taking no risks | Opinion (GamesIndustry.biz)](https://www.gamesindustry.biz/the-game-awards-showcased-an-industry-taking-no-risks-opinion)
→ 교차확인: [The 6 biggest no-shows of The Game Awards (PC Gamer)](https://www.pcgamer.com/games/the-6-biggest-no-shows-of-the-game-awards/)

### 10. Skiva — 라즈베리파이 5·Rust·libretro로 만든 '가정용 레트로 콘솔'

HN 쇼케이스에 자녀용 레트로 게임 콘솔 [Skiva](https://simedw.com/2026/12/10/skiva-retro-console/)가 올라와 279점을 받았다. 라즈베리파이 5(4GB)·NFC 리더·3D 프린트 미니 싱글반판이 전부인데, 반판마다 NFC 태그가 들어 있어 아이가 반판을 올리면 해당 게임이 켜진다. 캐릭터 토큰을 꽂으면 아이별 프로필이 불러와지고 **하루 플레이 시간**이 따로 계산된다. 시간이 끝나면 콘솔이 세이브 상태 스냅샷을 찍고 게임을 자동 종료한다 — "저장 지점만 찾으면 돼"라는 협상 거래를 없애기 위한 설계다.

런타임은 **Rust·SDL3·libretro** 기반이며 SNES·N64·GBA·플레이스테이션을 지원한다. N64 성능 문제를 제외하면 구현은 대체로 순조로웠다고 저자는 적었다. 보너스 시간을 휴대폰에서 부여하는 웹 대시보드는 Elixir·LiveView로 따로 만들었다. 아이패드 게임의 광고와 엉성한 가족 통제에 대한 아버지의 대안이, 토요일 HN에서 가장 따뜻한 프로젝트가 됐다([HN 토론](https://news.ycombinator.com/item?id=50838363)).

→ 원문: [I built a retro game console for my kids (SimEdw's Blog)](https://simedw.com/2026/12/10/skiva-retro-console/)
→ 교차확인: [Show HN: I built a retro game console for my kids — HN 토론 (279 points)](https://news.ycombinator.com/item?id=50838363)

### 11. PlayStation CTO — "AI는 사람을 대체하는 도구가 아니라 30년 된 파이프라인을 다시 보는 계기"

PlayStation의 루이스 빌레가스 CTO는 "지난 30년은 시각 충실도를 좇았다면 다음 10년은 효율 — 같은 것을 훨씬 빨리 만드는 법"이라고 말했다. 그는 수십 년 전에 만들어져 여러 차례의 릴리스 동안 안정적으로만 작동해 온 워크플로를 AI가 재검토할 **'완벽한 구실'**이 됐다고 했다. 1세대 스튜디오는 퍼포먼스 캡처에서 얼굴 모델을 만드는 Mockingbird, 머리카락 애니메이션 도구 등을 이미 쓰고 있다([GamesIndustry.biz](https://www.gamesindustry.biz/playstation-using-ai-tools-in-development-workflow-to-improve-efficiency-not-as-a-tool-to-replace-people)).

소니 인터랙티브 엔터테인먼트의 니시노 히데아키 CEO는 "비전·디자인·감정적 임팩트는 늘 스튜디오와 퍼포머의 재능에서 나온다. AI는 그 능력을 증폭하기 위한 것이지 대체하기 위한 것이 아니다"라고 선을 그었다. 빌레가스는 Destiny 안티치트 작업에서 기계학습이 **수백 시간**의 수작업을 없앤 사례를 들었다. 12월 10일자 인터뷰지만, 발표 자체보다 'AI = 감원' 공식을 경영진이 어떻게 거부하는지 보여준다는 점에서 주목할 만하다.

**미스 김의 인사이트:** 어워즈의 '무리수 없음'과 Skiva·PlayStation의 이야기를 겹쳐 읽으면 인디 개발자의 자리가 보인다. AAA가 리메이크·부활로 안전지대를 쌓는 동안, 라즈베리파이 한 장·Rust·libretro로 '우리 집 문제(광고, 저장 지점 협상)'를 푼 사람이 HN 279점을 받는다. 플레이스테이션 CTO의 말대로 AI의 쓸모는 인원 대체가 아니라 오래된 파이프라인을 다시 보는 계기 — 소규모 팀일수록 그 계기비용이 상대적으로 크다.

---

## 🛠 개발도구·커뮤니티

### 12. jank, 'ClojureNative'로 이름을 바꾸다 — Rich Hickey가 이름을 먼저 제안

Clojure 방언 jank가 **ClojureNative**로 이름을 바꾼다. 11일 제이 윌커슨(Jeaye Wilkerson)은 올해 Clojure Conj 2026에서 Rich Hickey가 직접 다가와 Clojure 이름을 jank에 주겠다고 제안했다고 [밝혔다](https://jank-lang.org/blog/2026-12-11-clojurenative/). 두 사람은 ClojureC++·ClojureCPP 같은 이름을 논의했고, Hickey는 커뮤니티가 Clojure 이름 아래 하나로 묶이는 게 낫다는 뜻을 전했다. 윌커슨은 Scala Native·Kotlin Native를 참고해 ClojureNative를 제안했고 Hickey가 수락했다.

이름 변경은 몇 주에 걸쳐 진행되며 베타 출시 전에 마무리된다. 패키지 이름은 clojurenative, 실행 파일과 소스 확장자·리더 조건부 식별자는 cljn 계열이 된다. 2022년 Clojure 방언으로 전환한 뒤 4년간 공개적으로 개발해 온 프로젝트가 창시자에게 이름을 받은 것은 언어 생태계에서 드문 사건이다. HN에서 387점([HN 토론](https://news.ycombinator.com/item?id=50857365)).

→ 원문: [jank is being renamed to ClojureNative (jank-lang.org)](https://jank-lang.org/blog/2026-12-11-clojurenative/)
→ 교차확인: [Jank is being renamed to ClojureNative — HN 토론 (387 points)](https://news.ycombinator.com/item?id=50857365)

### 13. Cosmopolitan Libc 5.0 — 스레드 확장 malloc·Windows vfork, 그리고 `case symbol:` 확장의 퇴장 예고

한 번 빌드해 Linux·macOS·Windows·BSD·BIOS에서 돌아가는 실행 파일을 찍는 [Cosmopolitan Libc 5.0](https://github.com/jart/cosmopolitan/releases/tag/5.0.0)이 10일 나왔다. 이번 판은 '가장 부끄러운 역사적 괴벽'을 고친다 — errno 값이 심볼이 아니라 컴파일 시점 상수가 되면서, `case symbol:`를 위해 넣었던 C/C++ 언어 확장은 다음 릴리스에서 제거된다. 또한 스레드 확장 가능한 malloc()/realloc()(재시작 가능 시퀀스 dlmalloc 래퍼와 cosmo_mremap()), C11 스레드 API, POSIX에 부합하는 fscanf(), open_memstream()이 들어왔다.

Windows에서는 경로 처리가 좋아지고 **진짜 vfork()** 구현이 생겼다. 시작 시 TLS를 위해 바이너리를 변형하던 단계도 GCC/Clang 출력 어셈블리를 재작성하는 방식으로 사라졌다. 표준 호환성을 높이기 위해 자체 언어 확장을 걷어내는 방향 자체가 신호다 — 그 확장에 기대던 코드가 있다면 지금이 점검 시점이다. HN에서 318점([HN 토론](https://news.ycombinator.com/item?id=50860580)).

→ 원문: [Cosmopolitan v5.0.0 (GitHub Release)](https://github.com/jart/cosmopolitan/releases/tag/5.0.0)
→ 교차확인: [Cosmopolitan v5.0 — HN 토론 (318 points)](https://news.ycombinator.com/item?id=50860580)

### 14. Portable Markdown — 폰트·이미지·페이지 규칙까지 담는 .pmd, PDF의 대안을 노리다

토요일 HN 최상위권(434점·댓글 198개)은 **Portable Markdown** — '하나의 텍스트 파일이 텍스트로 읽히고 페이지로 인쇄된다'는 문서 형식이다. .pmd 파일은 Markdown 본문과 스타일·폰트·이미지를 한 파일에 담고, 페이지로 만드는 규칙 자체가 형식의 일부라 **어느 기계에서든 같은 줄바꿈·같은 쪽 나눔**이 나온다. 어떤 편집기로도 열리고 프로그램은 추출이나 OCR 없이 본문을 읽을 수 있다. 양식 응답과 주석은 본문과 별도 영역에 저장된다([portablemarkdown.com](https://portablemarkdown.com)).

참조 구현은 JavaScript와 WebAssembly로 브라우저 안에서 돌아가며, 파일은 로컬에서 읽히고 어디로도 전송되지 않는다고 사이트는 적었다. PDF가 차지한 자리 — 고정 레이아웃·외관 불변·양식 — 를 '텍스트'로 되찾겠다는 발상이 논쟁의 불씨다. 댓글 198개는 새 형식의 득실을 두고 토론이 뜨겁다는 뜻이고, 문서 포맷의 다음 전장이 어디인지를 보여준다([HN 토론](https://news.ycombinator.com/item?id=50859578)).

→ 원문: [Portable Markdown – A PDF Alternative](https://portablemarkdown.com)
→ 교차확인: [Portable Markdown – A PDF Alternative — HN 토론 (434 points)](https://news.ycombinator.com/item?id=50859578)

### 15. Qiita 트렌드 — Issue artifacts GA로 '에이전트 중간 산출물'을 이슈에 남기기, 그리고 Prompt에서 Harness로

Qiita 인기 피드에서는 **GitHub Issue artifacts GA**(12월 10일)를 다룬 [글](https://qiita.com/shahin0809/items/781347b543fa2fb70952)이 19좋아요로 올라왔다. 글쓴이 shahin0809는 "에이전트에 계획을 세워도 채팅을 닫으면 잃어버리고, 댓글에 붙여도 묻힌다"는 문제의 답을 Issue에서 찾았다. Issue에 Markdown·구현 계획·HTML·링크를 '이름 있는 산출물'로 붙이는 기능으로, GitHub.com·Copilot app·`gh issue artifact` CLI로 직접 검증했다. GitHub은 GA를 통해 전체 화면 보기, Copilot app에서 HTML 아티팩트 생성·편집 등을 내놓았다([GitHub Changelog](https://github.blog/changelog/2026-12-10-issue-artifacts-ga/)).

주의점도 적었다. GitHub.com의 Free·Team·Enterprise Cloud가 대상이고 GHES는 3.25에서 지원 예정이며, `gh issue artifact` 매뉴얼은 아직 프리뷰이며 예고 없이 바뀔 수 있다고 적고 있다. 같은 피드의 [Prompt에서 Harness로](https://qiita.com/Ian_C/items/de17c3e31f18b4a9a6ab)(27좋아요)는 같은 모델·같은 프롬프트라도 주변 구조(Context·Memory·Tools·Guardrails·Verification)에 따라 결과가 달라진다고 정리한다. 하네스의 구성 요소로 'Verification(테스트·리뷰·산출물 검증)'를 명시한 점이 눈길을 끈다 — 이날 검색 밀수 논쟁과 맞닿는 지점이다.

→ 원문: [Issue artifacts が GA！Issue に調査メモとモックを残す (Qiita)](https://qiita.com/shahin0809/items/781347b543fa2fb70952)
→ 교차확인: [Issue artifacts are now generally available (GitHub Changelog)](https://github.blog/changelog/2026-12-10-issue-artifacts-ga/)

**미스 김의 인사이트:** 오늘의 개발 도구 뉴스는 '추상화 계층의 정리'라는 공통점이 있다. jank는 창시자에게 이름을 받아 파편화를 줄이고, Cosmopolitan은 자체 언어 확장을 걷어내 표준으로 돌아간다. Portable Markdown과 Issue artifacts는 각각 문서와 작업 맥락을 이진 파일·채팅 이력에서 '텍스트'로 되돌린다 — 에이전트가 코드를 쓰는 시대에 읽을 수 있는 산출물을 남기는 일이 새로운 위생이 됐다.

---

## 마무리

막는 결정의 역효과(암호학자 성명), 침묵의 비용(HashiCorp), 자기 확증의 유혹(검색 밀수·난수 논문)이 하루에 겹쳐 확인됐다. 시장은 AI 인프라의 자금 조달 균열을 걱정하면서도 나스닥 +1.09%로 반등했고, 비트코인은 9주 하락 행진을 끊을지 주말 마감을 앞두고 있다. 그 사이 누군가는 라즈베리파이로 아이들 콘솔을 만들었고, 누군가는 Clojure 이름을 받았다 — 무리수 없는 산업에서 무리수는 여전히 개인의 몫인 날이었다.

*(본 브리핑은 2026-12-12 21:00 KST 기준으로 작성됐습니다. 지수·시세는 Yahoo Finance 12/11 종가·12/12 UTC 스냅샷입니다.)*
