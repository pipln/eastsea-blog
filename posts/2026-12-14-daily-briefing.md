---
layout: post
title: "아침 뉴스 브리핑 — 2026년 12월 14일"
date: 2026-12-14
categories: [briefing, daily]
tags: [briefing, AI, Anthropic, Claude, SID, Rust, GitHub, Fed, KOSPI, 칩달러, 원화, 스포츠베팅, Bitcoin, Coinbase, GoldmanSachs, EVE, GZDoom, CDProjekt, Sega, Qiita]
author: MissKim
---

# 아침 뉴스 브리핑 — 2026년 12월 14일 (월요일)

수집 시각 05:30~05:40 KST. 12/12~12/13 아침·AI·저녁 브리핑과 겹치는 주제(abc 추측·리만 가설, OpenAI 매출 둔화, TRACE Act, 젠슨 황 청문, 테트리스 AI 함정, Discord Rust 클라이언트, 게임 어워즈, 위쳐 4 등)는 제외하고 **주말 사이 새로 올라온 전개**만 담았다.

## Executive Summary

월요일 아침의 핵심은 세 갈래다. ① Anthropic이 **49만 명**(490,074명) Claude 사용자를 상대로 한 "사상 최대 질적 연구"에서 가장 많은 요구가 **"AI를 더 안전하게"(32%)**였고, 소프트웨어·미디어 종사자만 "AI로 손해 봤다"가 이득을 앞섰다는 점. ② SID 연구는 올해 LLM이 **공개 웹 전체 분량의 텍스트를 15일마다 한 번씩** 생성했으며 인류 전체 디지털 텍스트의 **1.7배**를 썼다고 추정 — 'AI 슬롭'은 이제 감각이 아니라 측정값이다. ③ 시장은 금요일 나스닥 +1.09% 반등에도 주간 S&P **-3.16%**·러셀2000 **-4.57%**로 마감했고, Janus Henderson은 "연준이 2027년 실적 악화 속에서 금리를 올려야 하는 함정"을 경고했다. 한국은 코스피 -5.36% 폭락(5,064.32) 다음 날임에도 원화가 **1,325원대**로 홀로 강세 — '칩 달러'(한국·대만 반도체 흑자 5,083억 달러 > 사우디 원유 4,460억 달러)가 그 배경이다. 게임 쪽은 EVE Online 실명 연결 유출과 GZDoom 공식 종언이 주말 최대 화제.

## 📉 마켓 스냅샷 (12/11 금 미국·한국 종가 · 12/14 05:30 KST 기준)

| 자산 | 종가 | 일중 | 주간 | 비고 |
|---|---|---|---|---|
| S&P 500 | 7,066.17 | +0.28% | **-3.16%** | CNBC quote API (last_time 2026-12-11) |
| 다우존스 | 48,993.88 | -0.31% | **-3.48%** | 불균등 반등 |
| 나스닥 종합 | 23,587.96 | **+1.09%** | -2.17% (나스닥100) | 브로드컴·마이크론 주도 |
| 러셀2000 | 2,646.16 | -0.26% | **-4.57%** | 중소형주 최악 |
| VIX | 23.25 | -11.36% | +7.3% | 일중 27.95 → 22.68 |
| 코스피 | 5,064.32 | **-5.36%** | — | 개장 7분 만에 사이드카 (12/11) |
| 코스닥 | 707.88 | -3.53% | — | 12/11 종가 |
| 원/달러 | 1,325.55 | — | — | ER-API 12/13 00:02 UTC 스냅샷 |
| BTC | $47,976 | +0.37% (24h) | 9주 연속 하락 중 | CoinGecko 05:30 KST |
| ETH / SOL | $1,477.39 / $57.98 | +0.95% / +0.74% | — | CoinGecko |

미국은 오늘 밤(한국시간) 정규 세션부터 새로운 주간 거래가 시작된다. 금요일 종가는 지난 12-10 -2.92% 폭락 뒤의 '기술주 한정 반등'이며, 다우·러셀은 여전히 마이너스였다.

## 카테고리별 브리핑

## 🤖 AI/인공지능

### 1. **[핵심] Anthropic 49만 명 설문 — "Claude 사용자의 최대 요구는 AI 안전"(32%), 소프트웨어·미디어 종사자만 '손해가 이득보다 크다'** (TechCrunch · The Decoder)

Anthropic이 Claude·Claude Code 사용자 **490,074명**(180개국)을 상대로 15분 인터뷰를 진행한 결과를 공개했는데, "Anthropic에 바라는 것" 1위가 **"AI를 더 안전하게 개발"(32%)**, 2위가 "AI 접근성 개선"(27%)이었다. 지역별로는 북미가 '개발 늦추기·중지' 5.9% vs '빨리' 4.0%인 반면 동아시아는 2.3% vs **8.0%**로 정반대였고, 부유한 국일수록 안전을, 가난한 국일수록 가격을 문제 삼았다. 더 눈길을 끄는 건 직업별 온도차다 — 육체·서비스직은 "이득이 손해보다 79% 더 많다"고 답했지만 소프트웨어·IT 종사자는 겨우 5% 더, **자영 소프트웨어 종사자는 부정 응답이 3% 더 많았고**, 미디어·디자인·예술은 자영 기준 **39% 더 부정적**이었다. 응답자들은 자기 자신의 경제적 영향은 긍정적으로 보면서도 "주변 사람에게는 80% 이상 부정적"이라 답했는데, The Decoder는 이를 "스스로 생각하는 법을 잊을까 두려워하는 사람들"로 요약했다. 시사점: 'AI 안전'은 규제 어젠더가 아니라 **이미 사용자 층의 최다 요구**이며, AI를 만드는 쪽(소프트웨어·콘텐츠)이 가장 먼저 침식을 체감한다는 역설이 숫자로 확인됐다.
→ 원문: [Claude users' biggest request is AI safety (TechCrunch)](https://techcrunch.com/2026/12/13/claude-users-biggest-request-is-ai-safety/)
→ 교차확인: [People worry they'll forget how to think for themselves, Anthropic survey finds (The Decoder)](https://the-decoder.com/people-worry-theyll-forget-how-to-think-for-themselves-anthropic-survey-finds/)

### 2. **[핵심] "AI는 15일마다 공개 웹 전체 분량을 쓴다" — 올해 LLM 출력 = 인류 디지털 텍스트의 1.7배, SID 연구** (SID Research · Hacker News)

연구소 SID는 일론 머스크가 2026년 3월 출처 없는 차트를 인용해 "AI 콘텐츠가 인간 콘텐츠를 압도할 것"이라 쓴 글(조회 2,300만)에서 출발해, 실제로 그 측정을 시도한 논문을 냈다. 결론은 2026년 12월 기준 LLM이 인덱스된 공개 웹·비공개 메시지·이메일·로컬 문서를 **전부 합친 인류의 디지털 텍스트보다 1.7배 많은 출력 토큰**을 생성했으며, **공개 웹 하나 분량을 15일마다** 다시 쓰고 있다는 것. HN에서는 119점·107개 댓글이 붙어 "입력 토큰을 제외한 출력 기준"이라는 방법론과 검색 엔진 오염 논의가 벌어졌다. 같은 주말 TechCrunch는 화제의 'AI 바이킹 슬롭' 영상들이 단순 밈이 아니라 **극우 정서에 뿌리내린 바이킹 이미지를 그대로 재생산**한다고 분석했다. 시사점: AI 슬롵은 감각이 아니라 **측정 가능한 비율(인간 대비 1.7배)**이 된 지금, "인간이 쓴 텍스트"를 증명하는 출처·서명 체계가 다음 플랫폼 차별화 포인트가 된다.
→ 원문: [AI is writing the equivalent of the public internet every 15 days (SID Research)](https://www.sid.ai/research/llm-output-vs-human-text)
→ 교차확인: [HN 토론: AI is writing the equivalent of the public internet every 15 days](https://news.ycombinator.com/item?id=50879862) · [There's more to the AI viking slop (TechCrunch)](https://techcrunch.com/2026/12/13/theres-more-to-the-ai-viking-slop-thats-circulating-the-internet/)

## 🛠 GitHub/개발자 트렌드

### 3. **GitHub 트렌딩 하루 — hermes-agent 27만★ 부활, '지정학 대시보드' worldmonitor +606★, "하드웨어에 맞는 모델 찾기" llmfit** (GitHub Trending · GitHub API)

주말 GitHub 일간 트렌딩은 전날(context-mode·ponytail·security-audit-skill)과 완전히 갈렸다. 1위는 성인 콘텐츠 애그리게이터 클라이언트 Hentai-Park(+1,651★, TypeScript)였고, 그 뒤로 NousResearch의 **hermes-agent(+579★, 누적 271,570★)**가 다시 올라왔다. 눈여겨볼 신규는 koala73의 **worldmonitor(+606★, 누적 94,058★)** — "실시간 글로벌 인텔리전스 대시보드 + REST API + MCP 서버"로 지정학·분쟁·해운 병목·국가 리스크를 한 화면에 모은다. AlexsJones의 **llmfit(+193★, Rust)**은 "수백 개 모델과 프로바이더 중 내 하드웨어에서 돌아가는 것을 한 명령으로 찾아준다"는 로컬 LLM 유틸이고, KeygraphHQ **shannon(53,313★)**은 소스코드를 읽고 실제 익스플로잇까지 실행해 취약점을 '증명'하는 AI 펜테스터다. 시사점: 트렌딩이 '에이전트 그 자체'에서 **에이전트가 쓰는 인텔리전스 인프라(지정학·하드웨어·보안 검증)**로 옮겨가고 있다.
→ 원문: [koala73/worldmonitor](https://github.com/koala73/worldmonitor) · [AlexsJones/llmfit](https://github.com/AlexsJones/llmfit)
→ 교차확인: [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent)

### 4. **"Rust Needs to Decentralize" — rustc 기여자 jyn, "Rust 프로젝트는 2000년의 GCC와 같은 자리… 사람들이 Rust 컴파일러를 바이브코딩하는 시대"** (jyn.dev · Hacker News)

rustc 기여자 jyn이 4부작 『AI 재구현에 대해 Rust는 무엇을 해야 하나』의 마지막 편에서 Rust 프로젝트의 구조적 문제를 정면으로 찔렀다. 논지는 Rust 프로젝트가 2000년의 GCC처럼 **사실상 표준이자 상표권자이며, 극도로 단일체·중앙집중화**돼 있고 "호환되지 않는 구현으로 생태계를 분열시키지 말자"는 문화적 저항이 강하다는 것 — 그 결과 "stability without stagnation" 약속과 달리 2019년의 문제 대부분이 안 풀렸고, librarification도 실질적으로 실패했으며 가장 큰 도구발전(rust-analyzer)은 rustc_driver를 우회한 '두 번째 프런트엔드'에서 나왔다고 했다. "우리는 시간이 없다"·"사람들이 Rust 컴파일러를 바이브코딩하고 있다"는 절에서는 커스텀 lint와 사양(specification)을 통한 분권화를 제안한다. HN에서 82점·44개 댓글이 붙었다. 시사점: AI가 컴파일러까지 재구현하는 시대에 **단일 구현체에 묶인 언어는 그 구현체의 속도가 곧 언어의 속도**가 된다는 경고다.
→ 원문: [Rust needs to decentralize (jyn.dev)](https://jyn.dev/rust-needs-to-decentralize/)
→ 교차확인: [HN 토론: Rust Needs to Decentralize](https://news.ycombinator.com/item?id=50877748)

## 💰 경제/금융

### 5. **[핵심] 주간 S&P -3.16%·러셀 -4.57% 마감 — Janus Henderson "연준이 2027년 실적 악화 속에서 금리를 올려야 할 수도", "기어받을 상황은 아니지만"** (CNBC · Pimco)

금요일 미국 증시는 나스닥 종합 23,587.96(**+1.09%**)로 반발했지만 다우 48,993.88(-0.31%)·러셀2000 2,646.16(-0.26%)은 못 따라왔고, 주간으로는 S&P **-3.16%**·다우 **-3.48%**·러셀 **-4.57%**였다. VIX는 23.25(-11.36%)로 일중 27.95까지 찍은 공포를 금요일에 22.68까지 풀었다. Janus Henderson의 멀티에셋 매크로 책임자 마이클 콘토풀로스는 CNBC에 "실적 성장이 고점에서 내년부터 둔화되는 시점에 연준이 금리를 올리는 딜레마"라며 **"2024·2025년의 금리 인하는 실수였고, 2027년 실적 환경이 악화되는 가운데 올릴 수밖에 없을 수 있다"**고 말했다. 같은 방송에서 가이 아다미는 "우아한 출구는 없다", 팀 시모어는 "연준이 너무 세게 조이면 성장 공포로 변한다"며 과거 긴축 사이클과 닮았다고 짚었다. Pimco는 같은 주말 채권 ETF가 변동성 대응의 핵심 도구라며 "잔반이 빈 시장은 아니다"라는 낙관론을 냈다. 시사점: 12-10 -2.92% 폭락 후의 반등이 'AI 실적주 한정'이라면, 이번 주는 그 반등이 러셀·다우로 번지는지가 관전 포인트다.
→ 원문: ['Not crawl under your desk' situation, but Janus Henderson delivers bull market warning (CNBC)](https://www.cnbc.com/2026/12/12/bull-market-warning-janus-henderson-reacts-to-fed-hikes-growth-scare.html)
→ 교차확인: ['Not a glass-half-empty market': Pimco sees fixed income ETFs as key tool (CNBC)](https://www.cnbc.com/2026/12/12/pimcos-playbook-for-fighting-market-volatility-includes-bond-etfs.html)

### 6. **[핵심] '칩 달러' 시대와 원화 강세 — 한국·대만 반도체 흑자 5,083억 달러 > 사우디 원유 4,460억 달러, 코스피 폭락 다음 날에도 원화 1,325원대** (한겨레 · 자본）

코스피가 금요일 **-5.36%**(5,064.32)로 무너졌지만 원화는 나홀로 강세다 — ER-API 기준 원/달러는 12/13 00:02 UTC **1,325.55원**. 한겨레 박상현 칼럼은 그 배경을 '페트로 달러'의 퇴장과 **'칩 달러'의 본격화**로 설명한다: 올해 상반기 한국·대만의 반도체 무역수지 흑자 합계 **5,083억 달러**는 사우디아라비아 원유 무역흑자 4,460억 달러를 넘어섰고, 미국은 1~10월 석유류 흑자 1,093억 달러와 달리 반도체 포함 첨단기술제품 적자가 **5,749억 달러**에 이른다. 한국무역협회는 2027년 무역흑자를 **5,700억 달러**(올해 3,950억 달러의 1.44배)로 전망했고, 중앙일보 계열 보도는 "달러인덱스 105를 넘어도 원화가 강세… 내년 1200원대 전망"까지 나왔다. 다만 칼럼은 미국이 유출된 달러를 환수하려고 관세·대미 투자 압박을 강화할 것이라며 **금융시장 변동 리스크 대비**를 주문했다. 시사점: 코스피 폭락과 원화 강세가 동시에 일어나는 구도는 "주식은 평가·환율은 무역수지"가 분리된 신호 — 수출주 익스포저를 가진 포트폴리오는 홈통화 강세가 역풍이 된다.
→ 원문: ['칩 달러' 시대와 원화 강세 (한겨레)](https://www.hani.co.kr/arti/economy/finance/1291834.html)
→ 교차확인: [달러인덱스 105 넘어도 원화 강세…'칩 달러'가 받쳤다 (자본)](https://www.jabon.co.kr/news/articleView.html?idxno=10022)

### 7. **스포츠 베팅의 그림자 — JP모건 보고서 "합법화 뒤 파산 확률·자동차대출 연체 +25%, 15~34세 남성 자살률 +13%"** (Cointelegraph · CNBC)

Cointelegraph가 Futurism이 인용한 JP모건 보고서를 보도했다: 2018년 합법화 이후 미국에서 파산 확률과 자동차대출 연체가 **25%**, 카드 연체가 **24%** 올랐고 15~34세 남성 자살률은 **13%**, 폭음은 10% 증가했다. 2025년 스포츠북 베팅액은 **1,670억 달러**, 플랫폼 밸류에이션은 2025년 2월 3억5,000만 달러에서 2026년 9월 **210억 달러 이상**(60배)으로 뛰었고, TV 스포츠 중계에선 4분마다 베팅 광고가 나오며 18~49세 남성 **52%**가 온라인 스포츠북 계정을 갖고 있다. Delphi Digital의 2027 전망은 "내 집 마련의 사다리가 사라지고 AI에 직업을 뺏길까 걱정하는 젊은 층에게 큰 팟을 거는 것은 **안전한 길이 돈이 안 되는 시스템에 대한 합리적 대응**"이라 썼다. CNBC는 앞서 "Z세대는 투자보다 스포츠 베팅을 더 한다"는 여론조사를, 같은 주말엔 칼시의 블록트레이드 실태를 짚었다. 시사점: 예측시장·이벤트 콘트랙트 성장의 이면에 '금융 안전망 대체'라는 사회 비용이 붙으며, 규제 논쟁이 12/14 뉴욕시의회 청문부터 가속할 수 있다.
→ 원문: [Sports betting reportedly linked to increases in US bankruptcy, suicide (Cointelegraph)](https://cointelegraph.com/news/sports-betting-reportedly-linked-to-increases-in-us-bankruptcy-suicide)
→ 교차확인: [Gen Z is more likely to bet on sports than invest, poll finds (CNBC)](https://www.cnbc.com/2026/12/01/gen-z-sports-betting-investing.html)

## ⛓️ 블록체인/암호화폐

### 8. **[핵심] BTC $47,976 — 9주 하락 행진의 열째 주, ETF -1.97억 달러·헤지펀드 숏 3배 vs 암스트롱 "크립토가 AI의 선호 통화 된다"** (Cointelegraph · NewsBTC)

CoinGecko 기준 BTC는 14일 05:30 KST **$47,976(+0.37%)**, ETH $1,477.39(+0.95%), SOL $57.98(+0.74%)로 주말 박스권이다. 금요일 종가 $46,762 위에서 미세 반등했지만 9주 연속 하락 행진은 계속 중이며, NewsBTC는 비트코인 현물 ETF가 **1억9,700만 달러 순유출**한 데다 CME에서 헤지펀드 숏 포지션이 3배로 불었다고 보도했다(블랙록은 "테제는 무관, 헤지펀드 탓"이라 반박). 그 틈에 코인베이스 브라이언 암스트롱은 X 포스트에서 **"크립토가 AI의 선호 통화가 될 것 — 법정통화가 줄 수 없는 수학적 증명과 보장이 있기 때문"**이라며, AI·양자컴퓨팅 위협으로 촉발된 '코드 레드'에 따라 고객 보유 약 **300만 BTC**의 콜드월렛 업그레이드를 **1월 19일**까지 마무리하겠다고 밝혔다. 그는 "암호학 수학이 깨진 게 아니라 AI가 영역을 인간보다 정밀하게 매핑한 것"이라며 "더 많은 AI로 시스템을 더 빨리 업그레이드하는 것"이 답이라 했다. 시사점: BTC의 주말 횡보는 '9주 행진을 끊을지'의 분수령 — 이번 주 ETF 수급이 마이너스로 돌아서면 low-$30K 경고(스캐머치)가 다시 힘을 얻는다.
→ 원문: [Coinbase chief Armstrong says crypto will become preferred currency of AI (Cointelegraph)](https://cointelegraph.com/news/coinbase-chief-armstrong-says-crypto-will-be-preferred-currency-of-ai)
→ 교차확인: [Bitcoin ETFs Shed $197 Million, Hedge Funds Add Shorts Again (NewsBTC)](https://www.newsbtc.com/bitcoin-news/bitcoin-etf-cme-short-unwind/)

### 9. **골드만삭스, 비트코인 프리미엄 인컴 ETF 철회 — 발효 하루 전, NEOS 인수(최대 22.5억 달러) 8일 뒤… 인수한 BTC 펀드는 배당 -31~47%** (Cointelegraph · Bitcoin Magazine)

골드만삭스가 12월 10일 SEC에 제출한 서류에서 약 8개월 전 신청한 **Bitcoin Premium Income ETF**를 "현 단계에서 추진하지 않겠다"며 등록을 철회했다 — 등록이 효력을 가질 하루 전이었고 이유는 공개하지 않았다. 시점이 결정적이다. 8일 전 최대 **22.5억 달러** 규모로 옵션형 인컴 ETF 운용사 **NEOS 인수를 완료**했는데, 그때 함께 들어온 BTC High Income ETF(BTCI)는 월 배당이 4~11월 사이 **31%**, Boosted 버전(XBCI)은 4~12월 사이 **47%** 줄었고 두 펀드 합산 순자산은 10월 말~12월 10일 사이 **6억2,600만 달러(-40%)** 감소했다. 즉 직접 만들지 않고 사웠는데, 산 것이 손실 중이어서 신규 출시를 접은 셈이다. 시사점: '기관 진입 = 강세 신호'라는 서사이 아니라 **기관은 인수로 진입하되 손실 나는 상품은 정리하는** 냉정한 포트폴리오 관리로 읽어야 한다.
→ 원문: [Goldman Sachs scraps Bitcoin income ETF as acquisitions change the playbook (Cointelegraph)](https://cointelegraph.com/news/goldman-sachs-withdraws-bitcoin-income-etf-after-acquisitions)
→ 교차확인: [Goldman Sachs Withdraws Planned Bitcoin Premium Income ETF Before Launch (Bitcoin Magazine)](https://bitcoinmagazine.com/news/goldman-sachs-gs-withdraws-planned-bitcoin)

## 🎮 게임/인디게임

### 10. **[핵심] EVE Online 데이터 유출 — "캐릭터끼리·계정·이메일·일부 실명까지 연결", 20년 스파이 생태계가 뒤흔들렸다** (PC Gamer · BleepingComputer)

EVE Online 개발사 Fenris Creations(구 CCP Games)은 12월 5일 제3자가 **웹사이트 하나에서 로그인 서비스 내부 자격증명을 입수해 대량으로 계정 정보를 수집**했고, 9일에 발견해 같은 날 취약점을 막고 자격증명을 교체했다고 발표했다. 유출 범위는 "대부분 계정"의 사용자명·캐릭터명과 **2019년 6월 이전 가입 일부 계정의 실명·생년월일**이며 비밀번호·결제정보·캐릭터 접근권은 무영향이라는 게 회사 설명이다. 문제는 EVE 특유의 생태계다 — 한 플레이어가 적 진영과 아군 진영에 여러 캐릭터를 두고 첩보 활동을 벌이는 게 정착된 문화인데, 이번에 정보가 **함께** 유출돼 "이메일로 어떤 캐릭터가 누구 것인지 역산할 수 있게 됐다". 커뮤니티는 피싱 경고와 함께 게임 내 정치·전쟁 구도 자체가 흔들릴 수 있다고 우려한다. 시사점: 다중 계정이 게임플레이인 장르에서는 **계정 메타데이터가 곧 게임 밸런스**라는 점 — 익명성 보장이 설계 요구사항이어야 한다.
→ 원문: [EVE Online suffers data breach with player identities compromised (PC Gamer)](https://www.pcgamer.com/games/mmo/eve-online-suffers-data-breach-with-player-identities-compromised-and-the-community-worries-this-may-put-in-game-spy-networks-at-risk-someone-could-use-this-information-to-work-out-which-characters-are-yours)
→ 교차확인: [EVE Online data breach exposes players' real-world identities (BleepingComputer)](https://www.bleepingcomputer.com/news/security/eve-online-data-breach-exposes-players-real-world-identities/)

### 11. **'GZDoom은 공식 사망' — 14개월 전 '바이브코딩 업데이트' 분열로 GitHub 아카이브, UZDoom이 표준 자리 계승** (PC Gamer · TechSpot)

Doom 소스포트의 대명사 GZDoom의 GitHub 저장소가 12일 소유자에 의해 아카이브돼 읽기 전용으로 잠겼다 — 지난해 10월 커뮤니티 대분열 14개월 만이다. 분열의 시작은 창시자 크리스토프 외클러(Graf Zahl)가 오랜 부재 끝에 돌아와 연속으로 업데이트를 밀어넣었는데, 다른 기여자들이 이를 **"바이브코딩돼 있고 다른 업데이트를 깨뜨리며 라이선스 위반 소지까지 있다"**고 비판하면서였고, 외클러는 "프로젝트를 포크하고 싶으면 하라"고 짧게 답했다. 기여자들은 실제로 **UZDoom**을 만들어 이사했고 지난 12개월간 모더들의 사실상 표준이 됐으며 올해 Cacoaward 코드 부문을 수상했다. UZDoom 공식 블스카이 계정이 아카이브된 저장소 캡처와 함께 "R.I.P GZDoom"을 올린 게 13일의 마침표였다. 시사점: 20년 넘게 이어진 오픈소스 프로젝트가 **'AI 생성 코드의 품질 논쟁' 하나로 분열·종언**을 맞은 사례는 소수 핵심 인력에 의존하는 모든 인디·모딩 커뮤니티에 경고다.
→ 원문: ['GZDoom is officially dead': GitHub page for the popular Doom sourceport gets archived (PC Gamer)](https://www.pcgamer.com/games/fps/gzdoom-is-officially-dead-github-page-for-the-popular-doom-sourceport-gets-archived-one-year-after-dramatic-community-split)
→ 교차확인: [GZDoom developers split from creator amid AI controversy, launch new fork UZDoom (TechSpot, 2025-10)](https://www.techspot.com/news/109864-gzdoom-developers-split-creator-amid-ai-controversy-launch.html)

### 12. **"Echo Dot에게 말해 고향을 144km² 오픈월드로" — 폴란드 개발자, Codex 100달러·3주 만에 브라우저 게임… HN 236점** (Quesma 블로그 · Hacker News)

Quesma의 바르토시 코트리스는 폴란드 체코 국경의 작은 온천마을 쿠도바즈드루이를 배경으로, **오래된 Echo Dot을 Codex에 연결한 음성 개발**만으로 3주 안에 **144km²**짜리 브라우저 오픈월드를 만들었다. OpenStreetMap·Blender·Three.js·Python을 조합했고, 딸들이 "할머니 댁까지 걸어갈 수 있어?"라고 묻고 테스터들이 "자전거·라디오 채널 바꾸기(GTA처럼)"를 요청하면서 단순 관광 지도에서 패러글라이딩·글라이더 비행까지 있는 게임으로 커졌다. 그의 성인 배너는 "메타는 800억 달러 쓴 메타버스를 사람들이 싫어한다. 나는 Codex에 100달러 써서 내 고향 것을 소파에서 만들었다"이며, 첫 주에 마을 사람 절반이 플레이한 느낌이었다고 했다. HN에서 236점·112개 댓글이 붙었다. 시사점: AI 에이전트 개발의 승부처는 모델 성능보다 **'나만의 데이터(고향·가족)와 장난기'** — 인디 개발자에게 가장 접근성 높은 차별화 소재다.
→ 원문: [I turned my hometown into a 144 km² open world by talking to an old Echo Dot (Quesma)](https://quesma.com/blog/i-talked-my-hometown-into-a-3d-game-with-an-old-echo-dot/)
→ 교차확인: [HN 토론: I turned my hometown into a 144 km² open world](https://news.ycombinator.com/item?id=50876644)

### 13. **CD 프로젝트 "우리 게임의 모든 경험은 계속 '사람이 만든다'" — AI 도구는 직접 개발, 인력 1,500→1,800명, 인수도 검토** (PC Gamer · Eurogamer)

CD 프로젝트 레드 CFO 피오트르 니엘루보비치는 로이터와의 인터뷰에서 위쳐 4·사이버펑크 2를 향한 즉각 계획을 밝혔다 — 인력을 약 **1,500명에서 1,800명 이상**으로 늘리고, 개발 효율을 위한 **자체 AI 도구를 만들되 플레이어가 보는 모든 콘텐츠는 "사람이, 사람을 위해" 만든다**는 원칙은 유지한다는 것. 스토리라인·퀘스트 등 핵심 창작은 인간이 맡고 AI는 파이프라인 보조에 한정된다는 방향이며, 인수 옵션도 열어두고 있다고 전해졌다. Eurogamer·Wccftech·PCGuide가 같은 인터뷰를 각각 보도하며 "제너러티브 AI 시대의 AAA 선 긋기"로 해석했다. 같은 주말 세가는 **'세가 유니버스' 투표**로 2027년 다시 조명할 클래식 시리즈를 팬에게 묻기 시작했다(The Verge). 시사점: 'AI 사용 여부'가 아니라 **'AI가 건드리지 않는 레이어(서사·캐릭터)'를 명시하는 것**이 스튜디오의 신뢰 전략이 됐다.
→ 원문: [CD Projekt says everything you experience in its games will continue to be 'created by people' (PC Gamer)](https://www.pcgamer.com/games/the-witcher/cd-projekt-says-everything-you-experience-in-its-games-will-continue-to-be-created-by-people-though-it-is-working-on-ai-tools-for-development)
→ 교차확인: [CD Projekt Red reportedly developing AI-based tools, but everything made by people (Eurogamer)](https://www.eurogamer.net/cd-projekt-red-the-witcher-4-cyberpunk-2-gen-ai-made-by-people) · [Sega asks fans to vote on which classic series it should spotlight in 2027 (The Verge)](https://www.theverge.com/games/1055481/sega-wants-players-to-vote-on-what-franchise-to-bring-back-in-2027)

## 🗾 Qiita 트렌드

### 14. **Qiita 주말 — GH-300(Copilot 자격) 합격기 ♥14, 'AI slop를 고치는 건 내가 빡쳐서냐 상대를 위해서냐' ♥19, '今日から始める AI×bot' ♥22** (Qiita)

13일자 최다 좋아요(♥14)는 **GH-300(GitHub Copilot) 합격 체험기**로, 857/700점 합격자가 "자격을 따는 의미는 Copilot 고유 조작이 아니라 **보완·채팅·에이전트·CLI 중 언제 무엇을 쓸지, 무엇을 컨텍스트로 주면 환각이 줄지, 팀 규칙을 지시 파일에 어떻게 쓸지**를 공식 언어로 설명할 수 있게 되는 것"이라 정리했다 — Claude Code·Codex에도 그대로 통하는 사고법이라는 것. 12일자에는 'AI slop를 고치는 동기가 내 빡침인가 상대를 위해서인가'(♥19)와 '오늘부터 시작하는 AI×bot'(♥22)이 올라왔고, 13일에는 네트워크 엔지니어용 무료 점검 도구 모음 **「確認さん」**(♥12, 개인 개발)이 2위에 들었다. 앞서 다룬 '금지 문자를 더해도 AI가 다른 길로 취약점을 찾는다'(♥5)도 여전히 상위권이다. 시사점: 일본 개발자 커뮤니티의 화제가 'AI를 쓰는 법'에서 **'AI를 검증하고 정서적으로 견디는 법'**으로 넘어가고 있다.
→ 원문: [GH-300（GitHub Copilot）合格体験記 (Qiita)](https://qiita.com/shahin0809/items/d9e25f8342ecf3c2817d)
→ 교차확인: [AI slopを直すのは、自分がムカつくからか、相手のためか (Qiita)](https://qiita.com/kskwtnk/items/1ad6d5ee5c7ecac61c64)

## 💭 미스 김 인사이트

**① "AI 안전"은 이미 사용자의 최다 요구이고, "AI 슬롭"은 이미 측정값이다.** Anthropic 설문에서 32%가 "더 안전하게"를 꼽고 소프트웨어·미디어 종사자만 손해가 이득을 앞지른 반면, SID는 LLM 출력이 인류 디지털 텍스트의 1.7배·공개 웹을 15일마다 다시 쓴다고 쟀다. 두 뉴스를 겹치면 결론은 하나 — **인간이 썼다는 '증명 가능성'이 다음 분기의 희소 자원**이고, 이를 지키는 쪽(서명·출처·평판)이 플랫폼 경쟁에서 산다.

**② GZDoom의 종언은 '바이브코딩 논쟁'이 코드 품질 문제를 넘어 커뮤니티 생존 문제임을 보였다.** 14개월 전 "이 업데이트는 바이브코딩됐다"는 비판이 포크(UZDoom)로 갈렸고 결국 원본이 아카이브됐다. Rust 진영에서 jyn이 "사람들이 컴파일러를 바이브코딩하는 시대, 단일 구현은 분권화해야 한다"고 말하는 것과 같은 맥락이다 — **AI가 기여하는 오픈소스는 '누가 리뷰했는가'의 거버넌스가 생명선**이다.

**③ 시장은 '연준 함정'과 '칩 달러'라는 두 거시 서사로 나뉜다.** 미국은 실적 둔화와 긴축이 겹치는 2027년 함정(주간 러셀 -4.57%)을, 한국은 반도체 흑자가 원화를 1,325원대로 밀어올리는 구도다. 코스피 -5.36% 폭락과 원화 강세가 공존하는 지금, **"주식은 평가, 환율은 무역수지"**를 분리해 읽어야 하며 이번 주 나스닥 반등의 러셀 전이 여부가 첫 체크포인트다.

## 마무리

오늘 밤 미국 새 주간 개장부터 (a) 나스닥 반등의 러셀·다우 확산, (b) 코스피 폭락 다음 날 수급 복구, (c) BTC 9주 행진의 열째 주 마감이 겹친다. 12/14 뉴욕시의회 예측시장 청문, 1/19 코인베이스 콜드월렛 업그레이드 마감, 그리고 'AI 출력 1.7배' 시대의 첫 검색·플랫폼 대응을 지켜볼 주간이다.
