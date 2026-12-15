---
layout: post
title: "아침 뉴스 브리핑 — 2026년 12월 16일"
date: 2026-12-16
categories: [briefing, daily]
tags: [briefing, Wikipedia, openpilot, Tesla, Lyria4, hotd0g, iOS, Go, Decepticon, Fed, PPI, Oracle, G20, TrumpXi, Nvidia, KOSPI, CFTC, Kalshi, Bitcoin, CertiK, Vitalik, EpicGames, GTA6, sbox, Xbox, Qiita, Muse]
author: MissKim
---

# 아침 뉴스 브리핑 — 2026년 12월 16일 (수요일)

수집 시각 06:20~06:35 KST. 미국 12/15 세션은 **동계 표준시 기준 16:00 ET(07:00 KST) 마감** 직후 CNBC quote API가 돌려준 확정 종가(16:20 ET)다. 마이애미 G20 2일차(미국 시간 12/15)와 트럼프–시진핑 만찬은 이 브리핑 시점 기준 **진행 예정**이다. 12/13~12/15 브리핑이 이미 다룬 주제(Skydive·Gemini Agent·HashiCorp·GitHub Sponsors·KOTOR 리메이크·BTC 13년 만의 최악의 12월)는 **그 이후 전개만** 담았고, Wikipedia 하드웨어 비용·openpilot 1.0·Lyria 4·iOS 제로데이 hotd0g·Go 팀의 LLM 시대 성찰·CertiK 연간 보고서는 3일 내 어떤 브리핑에도 등장하지 않은 신규 항목이다.

## Executive Summary

수요일 아침의 핵심은 네 갈래다. ① **S&P 500이 7,000선을 붕괴했다** — 12/15 확정 종가 **6,893.46(-1.30%)**, 다우 **-786.04pt(-1.62%)**, VIX **25.40**. 뉴욕 연준 윌리엄스는 "내년 추가 인상이 적절할 것"이라며 **AI의 인플레 효과**를 근거에 넣었고, 11월 PPI는 -0.1%지만 코어는 **+0.4%**로 예상을 웃돌았다. 칼시에서 S&P의 '연말 플러스 마감' 확률은 이달 초 90% 이상에서 **70%**로 떨어졌다. ② **AI의 '외부 비용'이 곳곳에서 청구되고 있다** — 위키미디어는 AI 데이터센터 수요로 **하드웨어 비용이 1년 만에 3배($4~5M → $13M)**로 뛰었고, Go 팀은 LLM 생성 기여가 3배로 늘며 **랜딩율이 30%로 절반**이 됐다고 밝혔다. ③ **마이애미 G20 2일차에 트럼프–시진핑 4차 회담(만찬)**이 예정된 가운데 로이터는 **엔비디아가 중국행 AI 칩 출하를 일시 중단**했다고 보도했다 — 수출규제상 판매가 가능한데도, 젠슨 황 수사 국면을 의식한 것으로 풀이된다. 한국은 코스피가 **-2.36%(5,010.04)**로 5,000선을 턱걸이했고 외국인은 **3조1,283억**을 팔았다. ④ **BTC는 $45K를 깨고 $43,650까지 밀린 뒤 새벽 $45,235(-2.53%)**다 — CertiK는 2026년 크립토 해킹 피해가 **$96억(+149%)**로 지난 3년 합을 넘었다고 집계했다. 보안 쪽에서는 **iOS 15.0~27.3(RC) 샌드박스 탈출 제로데이 'hotd0g'**가 Apple의 무응답에 공개돼 HN 1위(1,319pt)다.

## 📉 마켓 스냅샷 (미국 12/15 확정 종가 · 한국 12/15 종가 · 12/16 06:21 KST 기준)

| 자산 | 수치 | 변동 | 비고 |
|---|---|---|---|
| S&P 500 | 6,893.46 | **-1.30%** | -91.12pt, CNBC quote API 16:20 ET, 7,000선 붕괴 |
| 다우존스 | 47,713.51 | **-1.62%** | -786.04pt, 연중 손익 마이너스 전환 |
| 나스닥 종합 | 23,106.43 | -0.87% | -202.32pt |
| VIX | 25.40 | **+3.21%** | +0.79, 전일 24.61 → 25 |
| 코스피 | 5,010.04 | **-2.36%** | -121.20pt, 장중 -4.51%(4,899.99) |
| 코스닥 | 740.52 | +0.86% | +6.35pt, 장중 715.98 → V자 반등 |
| 원/달러 | 1,324.77 | - | ER-API, 12/15 00:02 UTC 스냅샷 |
| BTC | $45,235 | **-2.53%** (24h) | CoinGecko 06:21 KST, 게재 시점 저점 $43,650 |
| ETH | $1,402.76 | -1.47% (24h) | CoinGecko |

---

## 🔬 AI/인공지능

### 1. **[핵심] Wikipedia 하드웨어 비용 1년 만에 3배 — AI 데이터센터가 부품값을 올리고 AI 봇이 트래픽을 갉아먹는다** (Ars Technica · The Verge)

Wikimedia Foundation이 12/11 블로그에서 **하드웨어 비용이 2025년 12월 이후 3배로 뛰었고 "가까운 시일 내에 완화 기미가 없다"**고 밝혔다. 연간 하드웨어 구매비는 그간 **$4~5M** 수준이던 것이 올해 회계연도 **$13M**이 됐으며, 위키백과 등 모든 프로젝트를 클라우드가 아닌 **자체 서버 약 2,500대**에 호스팅하는 원칙을 지켜온 조직으로서는 이례적인 급등이다. Ars Technica는 원인을 실리콘밸리의 AI 인프라 빌드아웃이 만든 부품 공급 압박으로 짚었고, The Verge는 같은 보도에서 AI 봇·스크레이퍼 트래픽이 인프라를 "지속적으로 압박하고 있다"는 재단 설명을 함께 전했다(12/15). AI 모델의 학습 원천이 바로 이 '인류의 공동 텍스트 코퍼스'라는 점에서, AI 붐이 자기 원료의 유지비를 올리는 **역설적 비용 전가**가 시작됐다.

→ 원문: [Wikipedia's AI woes: Hardware demand triples costs, while scraping strains servers (Ars Technica)](https://arstechnica.com/gadgets/2026/12/wikipedia-publishers-hardware-costs-tripled-as-ai-data-centers-drive-up-prices/)
→ 교차확인: [Wikimedia says its hardware costs have 'tripled,' and AI bot traffic isn't helping (The Verge)](https://www.theverge.com/ai-artificial-intelligence/1056516/wikimedia-wikipedia-hardware-costs-ai-bots)

### 2. **[핵심] comma.ai 'openpilot 1.0' — 핸들·가속·브레이크를 하나의 엔드투엔드 모델로, 같은 날 EU는 테슬라 핸즈프리 27개국 승인** (comma.ai · TechCrunch)

comma.ai가 12/15 **openpilot 1.0**을 내놨다. 0.1 알파 10년 만의 정식 버전으로, **1,000만 분의 인간 주행 영상을 학습한 하나의 운전 모델**이 조향·가속·제동을 모두 담당하며 "빨간불에서 멈추는 규칙"은 누구도 코드로 쓰지 않았다고 블로그는 강조한다. 지원 차종은 **26개 브랜드 335대**(토요타·현대·포드·리비안 등), GitHub 스타 **6.4만**, 누적 주행 **4.2억 마일** 이상이며 'Hands off, Eyes on' — 운전자 주시 모니터링과 새로 상시 켜지는 졸음 감지를 전제로 한다. comma four 하드웨어는 **5분 만에** 기존 차에 꽂는다는 점이 핵심이다(HN 268pt·89코멘트). 같은 날 EU는 **테슬라의 운전 보조 소프트웨어를 27개국 전역에서 판매하도록 승인**했고, 한겨레는 "일반 도로에서의 핸즈프리는 처음"이라고 전했다(TechCrunch·한겨레 12/15). 자율주행 담론이 '레벨' 논쟁에서 **'내 차를 얼마나 빨리, 얼마나 싸게 업그레이드하느냐'는 설치 경쟁**으로 넘어간 날이다 — 현대차가 지원 목록에 있다는 점은 국내 차주에게도 실질적 의미가 있다.

→ 원문: [Introducing openpilot 1.0 (comma.ai)](https://blog.comma.ai/openpilot1.0/)
→ 교차확인: [Tesla gets green light to sell its assisted-driving software across the EU (TechCrunch)](https://techcrunch.com/2026/12/15/tesla-gets-green-light-to-sell-its-assisted-driving-software-across-the-eu/)

### 3. **Google DeepMind 'Lyria 4' — 음악 생성에서 '공동 제작'으로, 구간 단위 편집과 DAW 내보내기** (Google 블로그 · Ars Technica)

Google DeepMind가 12/15 음악 모델 **Lyria 4**를 공개하고 포지션을 "co-production(공동 제작)"으로 못 박았다. 같은 날 공개된 **Google Flow Music**은 뮤지션이 자기 녹음을 가져오고, 대화로 곡 구조를 잡고, **스템과 구간을 편집해 DAW 워크플로로 내보내는** 스튜디오 환경이며, 생성·편집 기능은 Gemini API·AI Studio·Gemini for business에도 열린다(보컬 업로드는 '곧'). Ars Technica는 "더 많은 창작 통제권"을, VentureBeat는 "**음악의 Nano Banana**"이자 기업용으로도 쓸 수 있는 모델로 요약했고, TNW는 "곡 전체를 다시 만들지 않고 한 구간만 고친다"는 점과 SynthID 워터마크를 짚었다(HN 28pt). 12/15 AI 브리핑의 Magenta RealTime 3에 이어 음악 AI의 무게중심이 '생성'에서 **'세션 뮤지션처럼 부분 수정하는 것'**으로 옮겨가고 있다 — 편집 단위가 작아질수록 'AI 곡인가'를 묻는 자체가 무의미해진다.

→ 원문: [Lyria 4: Evolving music generation into co-production (Google DeepMind)](https://blog.google/innovation-and-ai/models-and-research/google-deepmind/lyria-4/)
→ 교차확인: [Google announces Lyria 4 music AI with more "creative control" (Ars Technica)](https://arstechnica.com/google/2026/12/google-announces-lyria-4-music-ai-with-more-creative-control/)

## 🧑‍💻 GitHub/개발자 트렌드

### 4. **[핵심] iOS 제로데이 'hotd0g' 공개 — iOS 15.0~27.3(RC) 샌드박스 탈출, Apple 무응답에 연구자가 직접 PoC 올려 HN 1위** (GitHub · Hacker News)

연구자 lostfnm은 12/14 GitHub에 **hotd0g**를 올리고 "작성 시점 기준 제로데이"라고 적었다. README에 따르면 **iOS 15.0부터 27.3 RC까지** 영향을 주는 샌드박스 탈출이며, Keychain·TCC·라이브 Health를 제외한 **/private/var/mobile의 Containers·Media·Library 전체를 읽고 쓸 수 있다**. 공격 경로는 Shortcuts 실행을 맡은 **siriactionsd(VoiceShortcuts)** 의 버그를 **PhotosFileProvider** 취약점과 체인한 것으로, 연구자는 "시간과 **토큰**을 좀 쓰기로 했다"고 적어 AI 보조 분석임을 시사했다(HN **1,319pt·629코멘트**로 1위). 제목 그대로 Apple의 응답이 없어 공개로 갔으며, 12/14 Cryptotimes는 바이낸스가 앞서 경고한 '아이폰 암호화폐 사용자 표적 공격'과 겹치는 맥락이라고 짚었다. 최신 베타(27.3 RC)까지 뚫린 샌드박스 탈출이 패치 전에 공개된 것은 iOS 사용자의 사진·파일·앱 샌드밀이 당분간 **'탈출 가능' 상태**임을 뜻한다 — 특히 모바일 지갑 사용자는 패치 전까지 기기 의존 서명을 피하는 것이 상책이다.

→ 원문: [lostfnm/hotd0g — iOS sandbox escape PoC (GitHub)](https://github.com/lostfnm/hotd0g)
→ 교차확인: [Researcher releases iOS zero-day after no response from Apple (Hacker News)](https://news.ycombinator.com/item?id=50906571)

### 5. **Go 팀의 고백 — "LLM 시대의 Go 기여": CL은 2배 이상, '캐주얼 기여' 3배, 랜딩율은 절반의 30%** (Go 블로그 · Hacker News)

Go 팀이 12/14 블로그 **Go Contributions in the LLM Era**에서 수치를 공개했다. 지난 3개월간 Go 프로젝트에 들어온 CL(Change List)은 작년 동기 대비 **2배 이상**이며 가속 중이고, '캐주얼' 기여는 **3배**로 늘었지만 **성공적으로 랜딩되는 비율은 절반으로 줄어 30%**다. 팀의 진단은 "기여의 1차 가치가 **what**(누구나 LLM을 불러 쓸 수 있다)에서 **why**(이 기여가 가치 있는가)로 옮겨갔다"는 것이며, 바이브코딩으로 충분한 소프트웨어와 보안·금융·의료·산업제어처럼 인간 검토가 필요한 소프트웨어를 구분했다(HN 225pt·52코멘트). 같은 날 HN에는 "LLM 시대에 어떻게 덜 똑똑해지는 걸 막나"를 묻는 **Ask HN(433pt·326코멘트)**, **Principles of Loop Engineering(467pt)**, Anthropic·OpenAI SDK가 Go 바이너리를 **75MB** 부풀린다는 글(120pt)이 함께 올라왔다. 12/12 Qiita의 'AI slop' 담론과 정확히 같은 방향 — **메인테이너의 검토 시간이 새로운 병목**이 됐고, 이는 채용·후원·스폰서 설계에도 반영될 것이다.

→ 원문: [Go Contributions in the LLM Era (The Go Blog)](https://go.dev/blog/llm-era)
→ 교차확인: [Go Contributions in the LLM Era (Hacker News)](https://news.ycombinator.com/item?id=50905666)

### 6. **GitHub 트렌딩 — '자율 침투 테스트 에이전트' Decepticon +1,689★, hyperframes는 이틀째 +3,188★, 스킬 저장소 2개(34만★급)가 동시 상위** (GitHub Trending · GitHub API)

12/15 일간 트렌딩 상위권에 **BitterSecurity/Decepticon**(+1,689★)이 올랐다. GitHub API 기준 총 **15,742★**·Python·2025년 6월 생성이며 공식 설명은 "**Autonomous Hacking Agent for Red Team**"이다. 어제 1위였던 **heygen-com/hyperframes**는 **+3,188★**(총 106,505★)로 이틀 연속 상위권이고, **mattpocock/skills**(+904★, 총 **348,150★**, "Skills for Real Engineers")와 **obra/superpowers**(+589★, 총 **338,440★**)가 '에이전트 스킬 프레임워크'로 나란히 올라왔다. 신규는 Rust로 짠 네이티브 Teams 클라이언트 **danieldaeschle/rusty-teams**(+616★, 1,763★, 10월 생성)와 금융시장 파운데이션 모델 **shiyu-coder/Kronos**(+109★, 49,418★), 3월 생성의 **openai/plugins**(+232★, 9,112★)다. 12/13 context-mode·ARTEX에 이어 **'자율 침투' 계열이 트렌딩에 다시 오른 것**과, 34만★짜리 스킬 저장소 두 개가 같은 날 상위권인 것은 같은 신호다 — 에이전트의 '도구 시장'이 모델이 아니라 **스킬·플러그인 포맷**에서 형성되고 있다.

→ 원문: [BitterSecurity/Decepticon (GitHub)](https://github.com/BitterSecurity/Decepticon)
→ 교차확인: [mattpocock/skills — Skills for Real Engineers (GitHub)](https://github.com/mattpocock/skills)

## 💹 경제/금융

### 7. **[핵심] S&P 7,000선 붕괴 — 6,893.46(-1.30%)·다우 -786pt, 윌리엄스 "AI 인플레 때문에 더 올린다", 코어 PPI +0.4%** (CNBC · Cointelegraph)

12/15 뉴욕 마감: S&P **6,893.46(-91.12pt, -1.30%)**, 다우 **47,713.51(-786.04pt, -1.62%)**, 나스닥 **23,106.43(-0.87%)**, VIX **25.40(+3.21%)**(CNBC quote API, 16:20 ET). 어제 15:31 ET 스냅샷(7,014.58)에서 하루 더 밀린 것이고, 다우는 연중 손익이 마이너스로 돌아섰다. 뉴욕 연준 **윌리엄스**는 "내년에도 추가 인상이 적절할 것(will likely be appropriate)"이라며 **AI의 인플레 효과가 연준의 과제를 복잡하게 만들고 부동산시장에도 영향을 줬다**고 말했고, 2% 목표 복귀는 2029년으로 봤다(CNBC 12/15). 같은 날 발표된 11월 PPI는 -0.1%지만 **식품·에너지 제외 코어는 +0.4%**로 예상을 웃돌았다(CNBC·Cointelegraph). 칼시에서 S&P의 '연말 플러스 마감' 확률은 이달 초 90% 이상에서 **70%**로 떨어졌고(CNBC), 장 마감 뒤 오라클은 "2030년까지 완전히 조달됐다"고 자신했지만 RPO **$6,380억**(+$1,150억)은 시장 기대($6,890억)에 못 미쳤다(TechCrunch 12/14). 필라델피아반도체지수 3%대 하락이 이어진 가운데 나온 수치라 **'AI 거래의 균열'이 지수 레벨에서 확인된 날**이다.

→ 원문: [New York Fed President Williams points to more rate hikes, cites AI's impact (CNBC)](https://www.cnbc.com/2026/12/15/rate-hikes-ai-new-york-fed-williams.html)
→ 교차확인: [US producer prices fall less than expected as Bitcoin slides to $44K (Cointelegraph)](https://cointelegraph.com/markets/us-producer-prices-fall-inflation-pressures-persist-bitcoin)

### 8. **[핵심] 마이애미 G20 2일차 — 트럼프–시진핑 4차 회담(만찬) 오늘 오전, 로이터 "엔비디아 중국행 AI 칩 출하 중단", 이재명–시진핑 16분 회동** (한겨레 · AFP/Yahoo)

G20 정상회의가 마이애미(트럼프 내셔널 Doral)에서 12/14 개막해 2일차인 12/15(한국시간 오늘 오전)로 접어들었다. **트럼프–시진핑 4차 대면 회담**은 2일차 만찬으로 예정됐고 무역휴전은 **1월 10일 만료**다 — 백악관은 중대 발표가 없을 것이라고 예고했고(AFP·Yahoo 12/15), BBC는 이틀간의 일정을 "중계된 트럼프 쇼"로 요약했다. 회담을 앞두고 **로이터는 엔비디아가 수출규제상 판매가 가능함에도 일부 AI 칩의 중국 출하를 일시 중단했다**고 보도했고(TechCrunch 12/15), 이는 젠슨 황 회장에 대한 수사 국면과 맞물려 풀이된다. 트럼프는 모디와 **미·인도 잠정 무역협정**에 서명했고(Fox News 12/15), G20 최종 선언문은 **사상 처음으로 기후변화 문구를 빠뜨렸다**(Bluewin 12/15). 이재명 대통령은 15일 오전(현지) 시진핑과 **16분간 별도 회동**을 갖고 "한반도·동북아 평화안정 유지가 한중 관계 발전에 중요하다"고 강조했으며, 시 주석은 "선의의 노력을 지속하겠다"고 화답했다(한겨레 12/16). 시장의 관전 포인트는 관세 합약이 아니라 **휴전 연장 확인과 엔비디아의 중국 출하 재개 여부**이고, 둘 다 한국 반도체 수출에 직결된다.

→ 원문: [이 대통령, 시진핑과 16분 약식회동…"한반도 평화·안정 유지 중요" (한겨레)](https://www.hani.co.kr/arti/politics/bluehouse/1292200.html)
→ 교차확인: [Trump to host Xi as G20 summit turns to energy and AI (AFP via Yahoo News)](https://www.yahoo.com/news/politics/articles/trump-host-xi-g20-summit-152630957.html)

### 9. **코스피 -2.36%(5,010.04) 5,000선 턱걸이 — 외국인 3조1,283억 순매도(SK하이닉스·삼성전자만 1조6,225억), 코스닥은 0.86% V자** (파이낸셜뉴스 · 서울신문)

12/15 코스피는 **5,010.04(-121.20pt, -2.36%)**로 마감했다. 5,105.12(-0.51%)로 출발한 지수는 장중 **4,899.99(-4.51%)**까지 밀린 뒤 저점 대비 **110.05pt** 반등하며 5,000선을 지켰다(파이낸셜뉴스·서울신문 마감시황). 외국인은 **3조1,283억**을 순매도했고 그중 **SK하이닉스 -8,497억·삼성전자 -7,728억**으로 두 종목만 1조6,225억이다 — 개인 +2조286억·기관 +3,067억이 버텼지만 지수 하락을 막기엔 부족했다. 간밤 필라델피아반도체지수 3%대 하락과 오라클 실적(수주잔고 감소·CAPEX 증가)이 부담으로 작용했고, 약 20조원 규모 자사주 매입 종료에 따른 수급 공백 우려, 은행주 최대 낙폭(미 금융 시스템 해킹 우려·미 국채금리 하락)이 겹쳤다. 반면 코스닥은 **740.52(+0.86%)**로 장중 715.98에서 V자 반등했고 외국인·기관은 레인보우로보틱스를 각각 419억·129억 사들였다. KB증권은 "연말 바닥을 다지는 과정"이라며 미국 PPI와 AI 투자 규제 범위가 변수라고 짚었다 — 전일 "+1.32% 반등"이 자사주가 지탱한 것이라던 어제 브리핑의 지적이 하루 만에 **외국인 8일째 매도**로 확인된 셈이다.

→ 원문: [외국인 3조 매도에 코스피 2.36% 하락…5000선은 지켰다 (파이낸셜뉴스)](https://www.fnnews.com/news/202612151606265065)
→ 교차확인: [[마감시황]코스피 2.36% 급락해 5010.04 마감…장중 4899.99까지 밀려 (서울신문)](https://www.seoul.co.kr/news/economy/securities/2026/12/15/20261215500167)

### 10. **오하이오·뉴욕 등 24개 주, CFTC 예측시장 규칙 제소 — "스포츠 베팅을 연방이 강탈", 칼시는 이미 '주식 퍼펫추얼' 시대** (CNBC · Ars Technica)

24개 주 연합이 12/14 CFTC를 상대로 **예측시장 규칙을 막아달라는 소송**을 제기했다(CNBC 12/14, Ars Technica 12/15). 쟁점은 칼시 등 플랫폼이 연방 규제 아래에서 **주 정부 허가 없이 스포츠 결과 계약을 파는 것**이며, Ars는 주 측이 이를 "불법적 권력 장악"으로 부른다고 전했고 Cointelegraph도 같은 소송을 보도했다(12/15). 전날 매사추세츠 최고법원은 칼시의 스포츠 계약 금지를 유지했고(12/14 Cointelegraph), CNBC는 자사가 칼시와 고객 유치·소수지분 관계에 있음을 함께 공개했다. 11/24 CNBC가 "칼시의 일일 '퍼펫추얼' 거래량이 예측시장을 넘어섰다"고 보도한 뒤로 규제 공백이 시장을 먼저 키웠고, 12/14 딥리서치가 짚은 '합법화 뒤 파산·자살률'의 사회비용 논쟁이 이제 **주 대 연방의 헌법적 구도**로 넘어갔다. 한국 독자에게는 예측시장이 S&P 연말 확률(70%) 같은 거시 지표로 이미 쓰이고 있다는 점에서, 규제가 매겨가는 신뢰도에 직접 영향을 준다.

→ 원문: [Coalition of 24 states seek to halt federal regulator's prediction market rule (CNBC)](https://www.cnbc.com/2026/12/14/24-states-challenge-cftcs-prediction-market-rule.html)
→ 교차확인: [24 states challenge Trump admin's "unlawful power grab" over sports gambling (Ars Technica)](https://arstechnica.com/tech-policy/2026/12/24-states-sue-trump-admin-to-stop-sports-gambling-on-prediction-markets/)

## ⛓️ 블록체인/암호화폐

### 11. **[핵심] BTC $45K 붕괴 — 게재 시점 $44,111(-7.5%)·저점 $43,650, 하이퍼리퀴드 2분간 $7,064만 청산, 새벽 $45,235로 소폭 회복** (Cointelegraph · FinanceFeeds)

비트코인은 12/15 **$45,000 심리적 지지선을 깨고** $44,111(24시간 -7.5%)까지 밀렸고 저점은 **$43,650**이었다(Cointelegraph·CoinGecko). 지난 수요일 고점 $50,833에서 13% 이상 하락한 것으로, 로이터 애널리스트는 $45,000을 넘어 **$40,000**을 다음 지지선으로 짚었다. 청산 규모도 컸다 — 하이퍼리퀴드에서 **2분 만에 $7,064만**이 청산됐고(KuCoin News), 전체 크립토 청산액은 **$6억4,600만**(FinanceFeeds 12/14)에 달했다. 코인베이스 주가와 서클 주가도 함께 떨어졌으며, 계기는 미국 기술주 매도의 아시아 확산과 **코어 PPI +0.4%**로 요약된다. 새벽 06:21 KST CoinGecko 기준 **$45,235(-2.53%)**, ETH **$1,402.76(-1.47%)**로 저점 대비 소폭 돌아온 상태다. 어제 브리핑의 "13년 만에 최악의 12월" 행진이 $45K 붕괴로 이어진 것이고, 연준 추가 인상 기대 + AI 자금조달 우려가 **리스크 자산 전반의 상관계수를 1로 되돌리고 있다**.

→ 원문: [Bitcoin falls below $45K as tech sell-off spreads to Asia (Cointelegraph)](https://cointelegraph.com/markets/bitcoin-below-45k-tech-sell-off-asia)
→ 교차확인: [Bitcoin Falls Below $45,000 as Crypto Liquidations Reach $646 Million (FinanceFeeds)](https://financefeeds.com/bitcoin-falls-below-45000-as-crypto-liquidations-reach-646-million/)

### 12. **CertiK "2026년 크립토 해킹 $96억, 지난 3년 합 초과" — 지갑 침해 12건→87건, 바이낸스 $64억이 3분의 2** + **비탈릭, 이더리움 안전성 목표 128→160비트 제안** (Cointelegraph · Decrypt)

블록체인 보안사 CertiK의 연간 집계에 따르면 2026년 크립토 도난·익스플로잇 피해는 **$96억**으로 2025년보다 **+149%**, **지난 3년 합계를 넘어섰다**(Cointelegraph·Decrypt 12/15). 10월 말 **바이낸스 해킹 $64억**이 증가분의 대부분이고, 익스플로잇이 $77억6,000만(521건)으로 가장 큰 축이며 **지갑 침해는 건수가 12건→87건**으로 가장 빨리 늘었다 — 피싱은 46.3% 줄어 $4억730만이다. 같은 날 비탈릭 부테린은 Ethereum Magicians 포럼에서 **이더리움의 장기 안전성 목표를 128비트에서 160비트로 올리자**고 제안했으며, 근거는 **AI 기반 암호해석**이 암호 기준을 깨는 비용을 계속 낮추고 있다는 것이다(Cointelegraph 12/15). 12/14 브리핑의 '2일 취소 창구' 제안에 이어 양자내성 주소 이전(12/12)까지, 이더리움 진영이 **AI·양자를 겹친 위협 모델**로 재편하고 있다는 뜻이다. 해킹의 주 전선이 스마트컨트랙트 버그에서 **'개인 지갑·키 관리'로 옮겨가고 있다**는 CertiK 숫자가 그 재편의 근거다.

→ 원문: [Crypto hackers shatter theft records with $9.6B haul in 2026: CertiK (Cointelegraph)](https://cointelegraph.com/news/crypto-hackers-shatter-theft-records-with-96b-haul-in-2026-certik)
→ 교차확인: [Crypto Hack Losses Hit Record $9.6B in 2026 as Binance Heist Dominates: CertiK (Decrypt)](https://decrypt.co/385134/crypto-hack-losses-hit-record-9-6b-in-2026-as-binance-heist-dominates-certik)

## 🎮 게임/인디게임

### 13. **[핵심] Epic COO "AI가 GTA 6급 게임을 만들 수 있다, 사람은 '재미 검증'만… 몇 달이면" — 같은 날 KOTOR 리메이크와 Spyro 스튜디오는 "AI 안 씀"으로 맞불** (PC Gamer · IGN)

Epic Games COO 다니엘 보겔은 **GTA 6 스타일의 게임이 AI의 손밖에 있지 않으며, 인간은 '재미의 검증(validation of fun)'에만 필요하고 그마저 몇 달이면 될 것**이라고 말했다(PC Gamer·IGN 12/14~15). 팀 스위니가 이를 재확인했고 TechSpot·ComicBook은 개발자·커뮤니티의 **반발(backlash)**을, shattered.io는 "AI가 만든 GTA VI의 유일한 병목은 '재미 검증'"으로 요약했다. 같은 날 PC Gamer는 정반대 신호를 둘 실었다 — **KOTOR 리메이크** 개발사는 "코딩에도 AI를 쓰지 않는다"고 밝혔고(어제 D&D 메커닉 기사의 후속), **Spyro: A Realm Beyond** 스튜디오는 **제너레이티브 AI 없이 2년 만에** 만들었다며 "우리는 스피드보트처럼 움직인다"고 강조했다. AAA 임원의 'AI 낙관'과 개발 스튜디오의 **'무(無)AI 브랜딩'이 같은 날 충돌**한 셈이다 — 인디·AA에게 'AI 안 씀'이 이제 비용 절감 논리가 아니라 **마케팅 차별점**으로 기능하기 시작했다는 점이 오늘의 신호다.

→ 원문: [Epic Games exec says GTA 6-style games are 'not out of the reach of AI,' humans are only needed for validation of fun (PC Gamer)](https://www.pcgamer.com/software/ai/epic-games-exec-says-gta-6-style-games-are-not-out-of-the-reach-of-ai-humans-are-only-needed-for-validation-of-fun-and-thatd-probably-only-take-a-few-months/)
→ 교차확인: [Epic Games COO Says Making a Game Like GTA 6 Is 'Not Out of Reach' for AI (IGN)](https://www.ign.com/articles/epic-games-coo-says-making-a-game-like-gta-6-is-not-out-of-reach-for-ai)

### 14. **Facepunch "인류 역사상 최악의 시기에 쉬운 엔진을 만들었다" — Garry's Mod 후계 s&box 무료화, Xbox Labs는 Rust로 PC 앱 1.7초 부팅** (PC Gamer · GamingOnLinux)

Garry's Mod의 후계 **s&box**가 12/15부터 **완전 무료 플레이**로 전환됐다(GamingOnLinux·Online Tech Tips). Facepunch은 10월 "우리가 틀렸다"며 F2P 전환을 예고했고(pcgamesn), PC Gamer 12/15 인터뷰에서는 "**재미있고 쓰기 쉬운 게임 엔진을 인류 역사상 최악의 시기에 만들어버렸다**"는 자조를 뽑아냈다 — UGC 엔진 시장이 로블록스·유니티·언리얼(Fortnite UEFN·12/13 브리핑의 UE 5.9) 사이에서 치열해진 상황에 대한 진술이다. 같은 날 **Xbox Labs**의 첫 프로젝트가 공개됐다 — **Rust로 작성한 새 PC 앱**이 **1.7초에 부팅**하고 메모리를 **70% 덜** 쓰며 초기 로딩을 최대 60% 줄인다고 회사는 주장한다(PC Gamer·The Verge·Pure Xbox 12/14~15). 12/13 Discord Phoenix에 이어 **대형 클라이언트의 Rust 재작성 흐름**이 게임 런처로 번진 것이고, '무료 엔진'과 '가벼운 런처'가 같은 날 나온 것은 플랫폼 수수료 모델 경쟁이 **설치·진입 장벽**까지 내려가고 있음을 보여준다.

→ 원문: ['We probably made an easy and fun-to-use game engine at the worst time in human history': Garry's Mod successor s&box goes free-to-play (PC Gamer)](https://www.pcgamer.com/software/platforms/we-probably-made-an-easy-and-fun-to-use-game-engine-at-the-worst-time-in-human-history-garrys-mod-successor-s-and-box-goes-free-to-play/)
→ 교차확인: [Garry's Mod successor s&box is now completely free to play (GamingOnLinux)](https://www.gamingonlinux.com/2026/12/garrys-mod-successor-sandbox-is-now-free-to-play/)

## 🗾 Qiita 트렌드

### 15. **Qiita 화제 1위(♥52)는 "PDF 광고를 쫓다가 모르는 VPN을 발견" — Meta Muse '통치 설정집'(♥21), 데이터사이언티스트 Agent Skills 3선(♥10)** (Qiita)

12/14자 최다 좋아요(**♥52**)는 Sabakan0123의 **「PDFの広告がうざいので調べていたら入れた覚えのないVPNが動いてて流石に激鬱」**이다. 데스크톱에 'PDF File Converter' 광고 팝업이 돋아난 뒤 소스를 열어보니 **"360 Security" 타이틀과 중국어 주석**이 보였고, 광고를 띄우던 보안 프로그램을 제거하자 **Microsoft Defender가 활성화되고 약 1초 뒤 트로이목마를 검출**했다는 기록까지 남았다는 내용으로 위협 인텔리전스 태그가 붙었다. 12/15 신규 상위는 john-Q의 **「私生活はMuseに賭けろ」(♥21)** — Meta의 개인 에이전트 Muse에 성격 분석을 부탁했다가 "**개인용 AI 에이전트를 기업 시스템처럼 통치하려는 사람**"이라는 대답을 듣고, 홈을 git으로 관리하고 반복 작업을 스크립트로 만들고 실패 시 동작까지 정의한 '통치 설정집'이다. ALeX_EXVS의 **「データサイエンティストの私が愛用するAgent Skills 3選」(♥10)**은 DS 코딩·컨설팅 PPTX·'AI 문체 제거(yomiyasu)' 세 스킬을 15초로 소개한다. 네트워크 도구집 **「確認さん」은 ♥68**로 1위를 지키고 있고, SF 소설을 읽으며 AI에 우주선 3D 모델을 만들게 한 글(♥38)도 상위권이다. 일본 개발자 커뮤니티의 화제가 'AI를 쓰는 법'에서 **'AI를 통치하는 법'**으로 넘어간 것이 어제 Copilot Decision models에 이어 오늘 Muse 설정집까지 두 날 연속 확인된다.

→ 원문: [PDFの広告がうざいので調べていたら入れた覚えのないVPNが動いてて流石に激鬱 (Qiita)](https://qiita.com/Sabakan0123/items/cc7fee4a8901f321d8b8)
→ 교차확인: [私生活はMuseに賭けろ 〜AIに「企業システムみたいに統治しようとする人」と言われた設定集〜 (Qiita)](https://qiita.com/john-Q/items/819c3c343439caf19cc0)

---

## 💭 미스 김 인사이트

**① 7,000선 붕괴는 'AI 비용의 인플레 전가'가 지수에 보인 날이다.** 윌리엄스는 추가 인상 근거에 AI의 인플레 효과를 넣었고, 오라클 RPO는 기대에 못 미졌으며, 위키미디어의 하드웨어 비용은 3배가 됐다. 세 사건은 따로 보면 각각 연준·실적·비영리 사정이지만, 함께 보면 **AI 인프라 수요가 부품값·임대료·인건비를 올리고 그 비용이 금리로 되돌아오는 순환**이다. S&P의 연말 플러스 확률 70%는 "하락이 끝났다"가 아니라 "아직 안 끝났다"의 신호로 읽는다.

**② 트럼프–시진핑 만찬과 엔비디아의 중국 출하 중단은 한국 반도체의 이중 노출이다.** 로이터가 전한 '판매 가능한데도 멈춘 출하'는 규제가 아니라 **수사 리스크의 자발적 회피**라는 점에서 관세 합약보다 더 예측하기 어렵다. 코스피는 그 하루 전에 외국인 3조1,283억을 맞았고 SK하이닉스·삼성전자가 그중 1조6,225억이다 — 오늘 오전 만찬 결과가 **휴전 연장 + 출하 재개**면 반등의 '질'이 바뀌고, 아니면 5,000선 턱걸이가 반복된다.

**③ 개인 보안의 최전선이 '모바일 OS'와 '지갑'으로 좁혀지고 있다.** hotd0g는 iOS 27.3 RC까지 샌드박스를 여는 제로데이가 패치 전에 공개됐고, CertiK은 지갑 침해가 12건→87건으로 늘었다고 집계했다. 둘 다 '서버가 아니라 내 기기'가 급소라는 같은 방향이며, 비탈릭의 160비트 제안은 그 위협 모델에 **AI 기반 암호해석**을 겹쳐 놓았다. Qiita 1위 글(모르는 VPN·Defender 검출)이 우연히 같은 주제인 것도 시사적이다.

**④ 게임 업계의 AI 균열은 '기능'이 아니라 '브랜딩'에서 갈린다.** Epic COO의 "몇 달이면 GTA 6급" 발언에 반발이 붙고, KOTOR 리메이크·Spyro는 "AI 안 씀"을 먼저 내세운다. 소비자에게 '사람이 만든 것'의 가격 프리미엄이 얼마인지가 내년 테스트이고, 인디에게는 **'무(無)AI 인증'이 저비용 차별화 수단**이 된다.

## 마무리

오늘 오전 (a) 마이애미 만찬에서의 트럼프–시진핑 회담과 휴전 연장 여부, (b) 엔비디아 중국 출하 재개·Oracle 발표의 후폭풍과 미국 12/16 세션, (c) Ethereum의 더 빠른 스테이킹 출금 테스트($20억 대기 물량)가 겹친다. 개발 쪽에서는 Go 팀이 말한 '랜딩율 30%'가 다른 대형 오픈소스 프로젝트에서도 확인되는지, 그리고 hotd0g의 Apple 패치 시점이 관전 포인트다.
