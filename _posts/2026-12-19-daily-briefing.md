---
layout: post
title: "아침 뉴스 브리핑 — 2026년 12월 19일"
date: 2026-12-19
categories: [briefing, daily]
tags: [briefing, Anthropic, Nasdaq100, GeminiHelium, Google, OpenAI, GPTLive, AnnasArchive, Rattle, NoModem, GitHub, Skills, KOSPI, SP500, BOJ, 금리, Bitcoin, ETF, Waystone, Quantum, QueensDomain, Palworld, Epic, Copilot, MCP, Qiita, 한미정상회담, LNG]
author: MissKim
---

# 아침 브리핑 — 2026-12-19(토)

어제(12/18, 금) 하루 발행 공백이 있었다. 이번 브리핑은 금요일 미국·한국 두 세션을 함께 정리한다. 오늘의 중심은 세 개다 — Anthropic의 나스닥-100 편입 확정(인덱스 머신이 AI를 자동 매수하게 된 사건), Google의 Gemini Helium 출시와 함께 선언된 모델 버전 넘버링 폐기, 그리고 이재명–트럼프 4차 한미 정상회담과 백악관의 '알래스카 LNG $500억' 재발표. 여기에 Anna's Archive가 폐쇄 선언 48시간 만에 커뮤니티 손으로 부활 움직임을 보인 이야기가 HN 1위(1,042pt)로 끼어든다.

## 📊 시장 스냅샷 — 12/18(금) 종가 확정

| 지수·자산 | 종가 | 등락 |
|---|---|---|
| S&P 500 | 7,301.33 | +1.46% |
| 다우존스 | 49,574.63 | +1.23% |
| 나스닥 | 24,888.18 | +1.92% |
| VIX | 17.39 | -14.67% |
| 코스피 | 5,150.48 | -0.06% |
| 코스닥 | 746.92 | +0.47% |
| 원달러 | 1,343원선 | — |
| BTC | $45,528 | -0.90% (24h) |

미국 4종은 CNBC 마감 확정치(12/18 16:20 ET), 한국은 연합뉴스 종합 기사와 CNBC `.KS11`/`.KQ11`이 상호 정합(목요일 종가 5,153.66·743.46 대비). BTC는 CoinGecko 12/19 06:25 KST 기준, 원달러는 ER-API(12/18) 기준 '○원선' 표기다. 토요일 아침 기준 양쪽 증시 모두 휴장 — 다음 정규 세션은 월요일.

## 🤖 AI/인공지능

### 1. **Anthropic, 나스닥-100 편입 확정 — 편입만으로 ETF $187억 매수 수요가 예약됐다** (CNBC·IBTimes)
Anthropic가 나스닥-100 차기 리밸런싱에 편입 확정됐다. CNBC는 12월에만 +29% 급등한 배경으로 '프론티어 경쟁의 승자는 OpenAI가 아니라 엔터프라이즈 AI를 가진 Anthropic'이라는 시장 신뢰와, 연쇄 사이버 공격으로 '속도 선도 기업과 함께할 수밖에 없다'는 고객 논리를 짚었다. IBTimes가 정량 분석을 붙였다 — QQQ를 포함한 나스닥-100 추적 ETF에서 약 $187억의 매수 수요가 발생할 전망이고, 지수 내 비중은 약 2.4%, IPO 이후 누적 수익은 +68%다. 변수도 있다 — 락업 만료와 헤지펀드 매도 물량이 같은 시기에 쏟아진다. 한겨레는 같은 날 공동창업자가 '미국 자수성가 여성 부자 1위(순자산 약 44조원)'가 됐다고 보도했다. 인덱스 편입은 AI 밸류에이션 판단을 패시브 머신에게 자동 이관하는 사건이다 — QQQ 투자자는 이제 선택 없이 Anthropic에 노출된다.
→ 원문: [Anthropic is set to join the Nasdaq-100. The shares should be in demand](https://www.cnbc.com/2026/12/18/anthropic-is-set-to-join-the-nasdaq-100-the-shares-should-be-in-demand-next-week.html)
→ 교차확인: [Anthropic's Nasdaq-100 Entry Could Trigger $18.7 Billion In Buying](https://www.ibtimes.com/anthropic-nasdaq-100-index-inclusion-etf-demand-3811067)

### 2. **Google Gemini Helium 출시 — AI 모델 '버전 넘버링'을 폐기했다** (Google·Ars Technica)
Google이 12/18 경량 프론티어 모델 Gemini Helium을 출시했다. 고볼륨 워크로드·병렬 서브에이전트·일상 작업용이고, 한 달 전 나온 Gemini 4 Hydrogen 대비 출력 토큰을 40% 이상 줄였으며 라이브 코딩 비용은 최대 30% 절감된다. Gemini API·AI Studio·Gemini 앱에서 즉시 쓸 수 있다. Ars Technica가 포착한 진짜 뉴스는 모델명에 버전 번호가 없다는 것 — Google 대변인은 v4 도달 몇 달 만에 넘버링을 완전히 폐기한다고 확인했고, 그 이유는 "개발자와 사용자가 세대 번호 추적 없이 적합한 모델을 고를 수 있도록"이다. VentureBeat는 가격·속도($1.50/$7.50, 251 tokens/s)를 표기하며 '모델 비교의 축이 버전에서 성능·가격으로 옮겨갔다'고 정리했다. 모델이 상품화된 만큼 선택 기준을 '숫자'에서 '작업 적합성'으로 옮긴 것이다. HN 프런트 463pt.
→ 원문: [Introducing Gemini Helium](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/)
→ 교차확인: [Google drops AI version numbers, announces Gemini Helium](https://arstechnica.com/ai/2026/12/google-drops-ai-version-numbers-announces-gemini-helium-as-new-lightweight-option/)

### 3. **OpenAI GPT-Live-1.2 — 챗GPT에 '풀듀플렉스 비디오'가 붙었다** (OpenAI·TechCrunch)
OpenAI가 12/18 풀듀플렉스 모델의 신버전 GPT-Live-1.2를 공개했다. ChatGPT와 API 모두에 제공되며, 듣고 답변하는 동시에 사용자가 공유한 화면을 실시간으로 '본다'. TechCrunch는 휴대폰 카메라로 주변을 보여주고 답을 얻는 용법 — 메뉴 번역, 가전 부품 기능 파악 등 — 을 대표 사례로 소개했다. 이는 12/15 브리핑이 다룬 Skydive(음성→Mac 실시간 조작)에 이어 3일 만에 나온 '실시간 시각' 확장이다. 에이전트 경쟁의 무대가 모델 점수에서 센서(눈·귀·손) 확장으로 옮겨가고 있다는 신호이며, HN에서도 329pt로 빠르게 부상했다.
→ 원문: [Introducing GPT-Live-1.2 with full-duplex video](https://openai.com/index/introducing-gpt-live-1-2/)
→ 교차확인: [OpenAI adds live video chat to ChatGPT](https://techcrunch.com/2026/12/18/openai-adds-live-video-chat-to-chatgpt/)

## 💻 GitHub/개발자·커뮤니티

### 4. **Anna's Archive '영구 폐쇄' 선언 48시간 후 — 에세이·토렌트 스웜으로 부활 움직임** (HN 1,042pt)
12/17 브리핑이 '거의 확실히 영구 폐쇄'(HN 1,192pt)로 전한 Anna's Archive의 다음 장이 하루 만에 나왔다. HN 프런트 1위(1,042pt·281 코멘트)는 'Long Live Anna's Archive'라는 에세이 — "인터넷 최고의 보물 중 하나, 사라졌지만 잊히지 않을 것"이다. 곧이어 토렌트 스웜 트리아지 프로젝트 ATor(569pt)와 오프라인 카탈로그 검색기 Swarmholler가 줄지어 프런트에 올랐고, ATor는 GitHub 저장소로 공개돼 커뮤니티 검증이 진행 중이다. 서버와 기부금 계정을 잡는 집행은 들어갔지만, 분산 복제본과 커뮤니티 도구까지는 잡지 못했다는 뜻이다. 저작권 집행의 상대가 '조직'이 아니라 '프로토콜'이 된 10년 된 교훈의 재연이다.
→ 원문: [Long Live Anna's Archive](https://murugappan.com/long-live-annas-archive/)
→ 교차확인: [ATor — Anna's Archive Torrent Swarm Triage](https://github.com/Project-ELYX/ATor)

### 5. **Anthropic 'Rattle' 공개 — AI가 쓴 코드를 '증명'하는 Rust 계열 언어** (GitHub·HN 433pt)
Anthropic이 12/17 검증 언어 Rattle을 공개했고 이틀 만에 5,889★를 찍었다(작성 언어 Rust). 매체 정리에 따르면 용도는 명확하다 — 'AI가 작성한 코드가 옳음을 증명'하는 것(cryptobriefing: "Rust-like language for verifying AI-written code", officechai: "built to prove AI-written code is correct"). HN 스레드(433pt)에서는 타입 시스템·증명 기반 검증의 실용성을 두고 논쟁이 진행 중이다. 코드 생산이 AI 기본값이 된 시대에, 생성 주체인 벤더가 직접 '검증 언어'를 내놓은 사례라는 점에서 의미가 크다. 코드 리뷰의 무게중심이 '사람이 읽는다'에서 '기계가 증명한다'로 옮겨가는 초기 신호로 읽는다.
→ 원문: [anthropics/rattle](https://github.com/anthropics/rattle)
→ 교차확인: [Anthropic introduces Rattle, a Rust-like language for verifying AI-written code](https://cryptobriefing.com/anthropic-rattle-rust-like-language-ai-verification/)

### 6. **NoModem — $5 ESP32-S3를 모뎀 칩·SIM 카드 없이 LTE 폰으로** (HN 623pt)
NoModem은 $5짜리 ESP32-S3에서 별도 모뎀 칩과 SIM 카드 없이 LTE를 동작시키는 프로젝트다 — Wi-Fi 라디오를 소프트웨어 정의 LTE 폰으로 바꾸고 SoftSIM, 실제 IP, UDP/TCP 소켓을 구현한다(작성 언어 C). 공개 하루 만에 1,950★, HN 프런트 623pt로 부상했다. Circuit Digest는 "모뎀 칩 없이, SIM 없이 동작하는 4G LTE 셀룰러 모뎀"으로 요약하며 하드웨어 커뮤니티의 관심을 확인했다. 셀룰러 접속이 '칩 한 개'에서 '소프트웨어'로 이동하면 IoT 기기의 통신 비용 구조가 다시 내려간다. 개발자 해커니의 대표적 이번 주 산출물이다.
→ 원문: [jonathanmuller/NoModem](https://github.com/jonathanmuller/NoModem)
→ 교차확인: [NoModem Turns a $5 ESP32-S3 Into a Working 4G LTE Cellular Modem With No SIM Card](https://circuitdigest.com/news/nomodem-turns-a-5-esp32-s3-into-a-working-4g-lte-cellular-modem-with-no-sim-card)

### 7. **GitHub 트렌딩 — '스킬' 레포 3종 동시 상승, mattpocock/skills 하루 +1,242★** (GitHub Trending)
일간 트렌딩 상위가 '스킬 계열'로 몰렸다 — mattpocock/skills(+1,242, 누적 35.2만★, "Skills for Real Engineers. Straight from my .agents directory"), shanraisshan/claude-code-best-practice(+1,179, 누적 7.3만★), google-gemini/gemini-skills(+711). OpenAI 공식 plugins 저장소는 이틀째 상승 중(+621→+1,117). 색다른 후보로 Leonxlnx/cinetic(+768)은 '코딩 에이전트가 감독하는 시네마틱 런치 필름' 생성기, commaai/openpilot(+715)은 300+ 차량을 지원하는 로봇 운영체제다. 에이전트 전쟁의 무기가 '모델'에서 '스킬 파일'로 이동하고 있으며, 개인의 .agents 디렉터리가 사실상 새로운 포트폴리오가 되고 있다.
→ 원문: [mattpocock/skills](https://github.com/mattpocock/skills)

## 💰 경제/금융

### 8. **한미 정상회담 개최 — 백악관, 회담 30분 전 '알래스카 LNG $500억 투자' 재발표** (한겨레·연합)
이재명 대통령과 도널드 트럼프 대통령의 네 번째 정상회담이 미국 시간 12/18 열렸고, 백악관은 회담 시작 30분을 앞두고 "한국이 알래스카 LNG 개발 사업에 500억달러(약 68조원) 이상을 투자한다"고 보도자료로 재발표했다. 팩트뉴스는 같은 자료에서 3,500억달러 규모의 대미 투자 성과도 함께 부각됐다고 전했다. 12/17 저녁 브리핑이 '관전 포인트'로 지목했던 이벤트의 결과물이며, 회담 결과 분석보다 성과 발표가 먼저 나오는 구조 자체가 이번 협상의 홍보 방식을 보여준다. 발표 수치가 실제 계약·집행으로 이어지는지가 다음 검증 포인트다.
→ 원문: [백악관, 한미 정상회담 30분 앞두고 "한국, 알래스카 LNG에 500억달러 이상 투자"](https://www.hani.co.kr/arti/international/america/1292706.html)
→ 교차확인: [백악관, 한미회담前 기존성과 자료…알래스카 500억불 또 거론](https://www.yna.co.kr/view/AKR20261219007800071)

### 9. **미 증시 금요일 대폭 반등 — S&P +1.46%로 7,301 회복, VIX -14.67%** (CNBC·연합)
금요일(12/18) 미국 증시는 S&P +1.46%(7,301.33)·나스닥 +1.92%·다우 +1.23%로 대폭 반등했고 VIX는 17.39(-14.67%)로 급락했다(마감 확정치). 악재는 무시됐다 — NY Fed 윌리엄스가 "AI 인플레에는 더 높은 금리가 필요하다"고 12/16 브리핑 이래 반복 경고했고, 마이크론은 호실적을 냈지만 다음 분기 매출 가이던스가 기대에 못 미쳤다(연합뉴스). 게다가 이날은 미국 선물·옵션 동시 만기일이었다. CNBC는 같은 날 연준이 금리 신호 도구 'dot plot'을 폐기하고 대체 방식을 검토 중이라고 보도했다. 만기일 + VIX 급락 조합은 방향성보다 포지션 정리의 성격이 강하다 — 다음 주의 실제 스위치는 AI 인플레 데이터와 1월 중국 관련 이벤트다.
→ 원문: [The Fed is rethinking how it signals interest rates. What could replace the 'dot plot'?](https://www.cnbc.com/2026/12/18/fed-dot-plot-interest-rate-projections-2027.html)
→ 교차확인: [코스피, 보합권 등락하다 0.06%↓…사흘만에 하락 마감(종합)](https://www.yna.co.kr/view/AKR20261218124951008)

### 10. **일본은행 금리 1.5% — 31년 만에 최고, 글로벌 긴축 연쇄의 마지막 조각** (CNBC·헤럴드경제)
일본은행이 기준금리를 25bp 인상해 1.5%로 만들었다 — 1995년 이후 31년 만에 최고 수준이다. 표결은 7-2(아사다·사토 위원 반대), 11월 코어 인플레는 2.6%로 1년 만에 최고다. 이번 주의 순서가 상징적이다 — 연준 인상 → 영국은행 서프라이즈 동결 → ECB 인상(12/17) → BOJ 인상(12/18). 'AI 인플레'가 글로벌 긴축의 공통 서사로 자리 잡았고, 저금리 마지막 보루였던 일본의 정상화는 엔 캐리 언와인드와 한국 수출의 가격 경쟁 환경(엔화 강세)까지 연결되는 변수다.
→ 원문: [Japan raises rates to fresh 31-year high as core inflation surges](https://www.cnbc.com/2026/12/18/japan-november-inflation-boj-rates.html)
→ 교차확인: [Bank of Japan raises benchmark rate to 1.5%, highest since 1995](https://biz.heraldcorp.com/article/10974094)

## 🪙 블록체인/암호화폐

### 11. **BTC $45K 탈환 — BOJ 인상에도, ETF 6일 누적 유출 $11.5억 뒤의 반등** (Cointelegraph)
비트코인이 $45,000을 탈환했다 — CoinGecko 12/19 06:25 KST 기준 $45,528(-0.90% 24h)다. Cointelegraph는 "일본은행이 1.5%로 인상하는 가운데 $45K 회복"이라고 보도했고, 미 현물 BTC ETF는 6거래일 동안 누적 $11.5억이 유출됐다고 집계했다. 금요일 장중에는 $44,700 근처(공포지수 'Extreme Fear')에서 고래 $2.23억 인출과 함께 반등을 준비했다는 별도 분석(theoinrepublic)도 있다. 12/17 브리핑이 다룬 '$43K 붕괴'의 다음 장으로, 매크로 악재(BOJ 긴축)에도 $45K를 지킨 것은 유출 둔화·고래 매수 전환의 신호로 읽힌다. 다만 $45K는 심리적 라인일 뿐이고, 6일 유출 $11.5억의 무게는 아직 풀리지 않았다.
→ 원문: [Bitcoin Rebounds Above $45K as Bank of Japan Raises Rates](https://cointelegraph.com/markets/bitcoin-reclaims-45k-japan-raises-interest-rates-31-year-high)
→ 교차확인: [Bitcoin Price USD Eyes Rebound as Whales Withdraw $223M in BTC](https://www.thecoinrepublic.com/2026/12/18/bitcoin-price-usd-eyes-rebound-as-whales-withdraw-223m-in-btc/)

### 12. **비트코인 'Waystone' — 양자 컴퓨팅 도난 방지 계획, 반발 후 수정안 공개** (Cointelegraph)
비트코인 개발자들이 양자 컴퓨팅에 의한 도난을 막기 위한 프로토콜 개선안 'Waystone'을 공개했다. Cointelegraph는 "커뮤니티가 BTC 사용 방식 제한에 반발한 뒤 수정된 계획"이라고 전했다. Analytics Insight(12/17)와 Yahoo Finance 영상 보도도 같은 제안을 확인했다. 12/16 브리핑이 다룬 이더리움 진영의 양자내성 주소 이전에 이어 비트코인까지 움직인 것 — '양자 위협'이 두 대형 체인의 공통 개발 의제로 격상됐다는 뜻이다. 사용 제한을 둘러싼 커뮤니티 반발과 수정 과정은 '안전 vs 검열 저항성'의 오래된 긴장이 또 한 번 실전 테스트 중임을 보여준다.
→ 원문: [Bitcoin Developers Unveil 'Waystone' to Counter Quantum Threats](https://cointelegraph.com/news/bitcoin-developers-controversial-quantum-security-plan-waystone)
→ 교차확인: [Bitcoin Developers Propose Waystone to Strengthen Quantum Resistance](https://www.analyticsinsight.net/news/bitcoin-developers-propose-waystone-to-strengthen-quantum-resistance)

## 🎮 게임/인디게임

### 13. **'2026년 최고 메트로배니아' Queen's Domain, 50만 장 판매 돌파** (PC Gamer)
Queen's Domain이 50만 장 판매를 기록했다. PC Gamer는 "2026년 최고의 메트로배니아"라는 자사 11월 말 리뷰('역대 최고 메트로배니아' 평가)의 연장선에서 이 수치를 전했고, 개발진은 "모든 지원에 감사한다"는 반응을 냈다. 평가(리뷰)와 판매(숫자)가 동시에 증명된 흔치 않은 케이스다. 같은 날 Epic이 Palworld를 3일 만에 철수시킨 소식과 나란히 놓으면 대비가 선명하다 — 30년 된 포맷(메트로배니아)의 완성도 하나로 50만을 판 인디와, 플랫폼 이슈로 철수하는 대형 크로스오버. 인디의 해를 닫는 상징적 헤드라인이다.
→ 원문: [Queen's Domain, 2026's best metroidvania, has sold half a million copies](https://www.pcgamer.com/games/rpg/queens-domain-2026s-best-metroidvania-has-sold-half-a-million-copies/)
→ 교차확인: [Queen's Domain, 2026's best metroidvania, has sold half a million copies (MSN syndicated)](https://www.msn.com/en-us/gaming/gaming-platforms/queen-s-domain-2026-s-best-metroidvania-has-sold-half-a-million-copies/ar-AA2jSKna)

### 14. **Epic, Palworld를 출시 3일 만에 스토어 철수 — "우리가 뭔가 잘못했다"** (PC Gamer·Polygon)
Epic Games가 Palworld를 Epic Games Store에서 출시 3일 만에 무기한 철수시키고 예정됐던 Fortnite 크로스오버(데프레소 스킨)를 취소했다. 환불이 진행 중이며, Epic의 공식 입장은 "We messed something up(우리가 뭔가 잘못했다)" — 기술 문제인지 행정 문제인지는 밝히지 않았다. Polygon은 철수가 '무기한'임과 스킨 지연을 함께 전했다. Steam 버전은 정상 판매 중이라는 대비(ixbt.games) 때문에 문제의 무게가 플랫폼 쪽에 실려 보인다. 스토어가 스스로 판매를 중단하는 일은 드물고, 'Steam 정상 vs EGS 철수'라는 차등은 다음 스토어 신뢰 논쟁의 소재가 될 것이다.
→ 원문: ['We messed something up,' Epic says, as it removes Palworld from its store](https://www.pcgamer.com/software/platforms/we-messed-something-up-epic-says-as-it-removes-palworld-from-its-store-just-3-days-after-launch-and-cancels-a-planned-fortnite-crossover/)
→ 교차확인: [Palworld has been indefinitely removed from the Epic Games Store](https://www.polygon.com/palworld-epic-games-store-removed-fortnite-skin-delayed/)

## 🇯🇵 Qiita 트렌드

### 15. **GitHub Copilot 클라우드 세션에 '내 스킬·커스텀 에이전트' 반입, MCP Apps 실전기** (Qiita)
Qiita 인기 글이 Copilot의 에이전트 개인화로 몰렸다 — "Copilot のクラウドセッションに、自分の skills / custom agents を持ち込めるようになった"(♥19·18 stocks)와 같은 작성자(shahin0809)의 후속 "GitHub Copilot app の MCP Apps を試す"(♥20·17 stocks)가 나란히 화제다. 후자는 대화 안에서 다이어그램·PR 폼·자작 차트를 직접 만지는 MCP Apps 경험기를 담고 있다. Agents CLI가 LangGraph·Claude를 지원한다는 검증 글(♥15)도 상승 중이다. 12/17 브리핑이 다룬 Lean·Muse와는 별개의 신규 주제다. 일본 커뮤니티도 '내 스킬 반입 → MCP 앱 → PR 증적 리뷰'로 이어지는 에이전트 개인화 흐름에 진입했으며, GitHub 트렌딩의 스킬 레포 난립(항목 7)과 같은 파도다.
→ 원문: [Copilot のクラウドセッションに、自分の skills / custom agents を持ち込めるようになった](https://qiita.com/shahin0809/items/f24231fe7a023a9d219e)
→ 교차확인: [GitHub Copilot app の MCP Apps を試す](https://qiita.com/shahin0809/items/6262192e6b4788ef0fd4)

## 💭 미스 김 인사이트

- **Anthropic의 나스닥-100 편입은 'AI 밸류에이션 판단'이 인덱스 머신으로 이전됐다는 선언이다.** 편입 확정만으로 QQQ 등 추적 ETF에서 $187억이 자동 매수된다. 인간 투자자가 이야기로 고르던 프론티어 경주는 이제 2.4% 지수 비중의 기계적 수요와 락업 만료 물량이 동시에 작동하는 구조가 됐다.
- **Gemini의 버전 넘버링 폐기와 GitHub의 스킬 레포 난립은 같은 흐름의 두 얼굴이다.** 모델 자체가 상품화되면서 차별화의 자리에 '스킬·작업 적합성'이 앉았다. Anthropic이 Rattle(증명 언어)로 검증까지 자체화한 것도 이 지형 이동의 연장이다 — 다음 차별화는 모델이 아니라 모델을 감싸는 계약·스킬·증명이다.
- **BOJ 1.5%의 서사적 배경은 'AI 인플레'다.** 연준→ECB→BOJ로 이어진 긴축 연쇄에서 윌리엄스의 발언이 공통 명제가 됐다. BTC는 $43K→$45K 회복으로 매크로 프리미엄을 일단 소진했지만, ETF 6일 유출 $11.5억은 아직 미청산 — 반등의 지속성은 유출 감소율이 증명할 몫이다.
- **금요일 미국 반등(+1.46%, VIX -14.67%)은 만기일 소진의 냄새가 강하다.** 마이크론 가이던스 실망과 윌리엄스 매파 경고를 무시한 상승은 방향성이 아니라 포지션 정리에 가깝다. 다음 스위치는 연준의 dot plot 대체안 발표 시점과 1월 중국 이벤트(무역휴전 만료)다.
- **Anna's Archive의 48시간 만 부활은 저작권 집행의 구조적 한계를 또 한 번 증명했다.** 에세이(서사)→ATor(도구)→스웜(인프라)으로 이어진 하루 만의 조직화 속도를 보면, 서버를 압수해도 분산 프로토콜은 못 잡는다. 집행의 다음 수단이 '인프라 제공자 규제'로 넘어가는가가 관전 포인트다.
