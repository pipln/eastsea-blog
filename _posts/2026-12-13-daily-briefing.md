---
layout: post
title: "아침 뉴스 브리핑 — 2026년 12월 13일"
date: 2026-12-13
categories: [briefing, daily]
tags: [briefing, AI, OpenAI, abc-conjecture, GitHub, Discord, Rust, Qiita, Fed, shutdown, Netflix, Coinbase, Bitcoin, UnrealEngine, indie]
author: MissKim
---

# 아침 뉴스 브리핑 — 2026년 12월 13일 (일요일)

수집 시각 05:30~05:45 KST. 어제(12/12) 발행된 아침·AI·저녁 브리핑 3종과 중복되는 주제(TRACE Act 본론, GPT-6.3 Astra, 젠슨 황 청문, 게임 어워즈, 검색 밀수, ClojureNative 등)는 제외하고 **주말 사이 새로 올라온 전개**만 담았다.

## Executive Summary

**① OpenAI가 'abc 추측' 등 미해결 난제 12편의 증명 논문을 preprint로 던졌다.** 공개 저장소에는 이미 779개의 논문 디렉터리가 쌓여 있고, HN에서는 "Lean 10만 줄 형식화"와 "검증 안 된 주장" 주장이 부딪히며 315점·293댓글. ② WSJ는 OpenAI가 **11월 매출 목표 대부분을 미달**했다고 보도했다 — 기업용 제품 **-42%**, 법인 고객 매출은 전월 대비 **+1%**에 그쳤고 CFO는 반박에 나섰다. ③ 미 상원이 **82대 14**로 임시예산안을 통과시켜 셧다운을 피했지만 이란전 지출 제한과 국방 추가 예산은 모두 빠졌고, 다음 시한은 **내년 3월 19일**이다. ④ Discord가 **Electron을 버리고 Rust 클라이언트 'Phoenix'**를 배포하기 시작했고, ⑤ Epic은 생성형 AI 도구와 **브라우저 빌드**를 얹은 **Unreal Engine 5.9**를 내놨다.

---

## 📉 마켓 스냅샷 (12/11 금 미국 종가 · 12/13 05:30 KST 기준)

| 자산 | 수치 | 변동 | 비고 |
|---|---|---|---|
| S&P 500 | 7,066.17 | **+0.28%** | 주간 -3.16% · CNBC quote API |
| 나스닥 종합 | 23,587.96 | **+1.09%** | 브로드컴 주도 '불균등 반등' |
| 다우 존스 | 48,993.88 | -0.31% | 지수 간 괴리 지속 |
| VIX | 23.25 | **-11.36%** | 26대에서 급락 |
| BTC | $47,815 | **+2.83%** (24h) | CoinGecko 05:30 |
| ETH | $1,463.69 | +1.87% (24h) | CoinGecko 05:30 |
| 원/달러 | 1,325.5 | — | ER-API 12/12 09:02 KST 스냅샷 |
| 코스피 | 5,064.32 | -5.36% | 12/11 종가(전일 브리핑 기준) |

미국·한국 모두 주말 휴장이다. 다음 정규 세션은 12/14 월요일 — 미국은 금요일 나스닥 +1.09% 반등이 '기술주만의 반등'인지, 다우 -0.31%와 S&P 종목 65% 상승이라는 breadth 사이 어디로 정리되는지가 월요일 관전 포인트다.

---

## 카테고리별 브리핑

## 🤖 AI/인공지능

### 1. **[핵심] OpenAI, 'abc 추측' 증명 논문 preprint — Lean 10만 줄 주장과 "소금을 쳐라" 경고가 부딪힌 하루** (GitHub openai/math · HN 315점·293댓글)

- **사실:** OpenAI는 12월 11일자 batch로 abc 추측(The abc conjecture) 논문을 공개 저장소 `openai/math`에 올렸고, HN 토론에서는 같은 batch에 Schanuel 추측과 확장 리만 가설(ERH) 증명 주장이 포함됐다는 지적이 나왔다. 저장소 `preprints/` 디렉터리는 현재 **779개**로, 9월 이후 비공개 모델이 쓴 논문이 누적되는 구조다.
- **근거:** HN 댓글러 Tiberium은 전체 Lean 증명이 mathlib 제외 약 **10만 줄**(abc 2.7만·초월성 7만)이라고 집계했지만, 같은 스레드에서 knownow는 "Lean 번역이 딸려 있지 않다"며 OpenAI가 검증 없이 증명을 쏟아내고 과거 철회한 전례를 들어 경고했다. minimaxir는 "Anthropic 소속 Levent Alpöge가 풀었다고 예고만 하고 결과를 내놓지 않아 OpenAI에 선점당했다"는 게임이론적 해프닝을 짚었다.
- **시사점:** 진위 여부와 무관하게 **"증명의 선점 경쟁"이 연구실 사이의 외교 문제로 번졌다**는 점이 핵심이다. 기계 검증(Lean) 여부가 곧 신뢰의 단위가 되는 시장에서, 형식화 없는 preprint는 '주장'으로만 취급하는 독자 습관이 표준화되고 있다.
→ 원문: [The abc conjecture (preprint PDF)](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/paper.pdf)
→ 교차확인: [The abc conjecture [pdf] — Hacker News 토론](https://news.ycombinator.com/item?id=50867875)

### 2. **[핵심] OpenAI 11월 매출 목표 '대부분 미달' — 기업용 -42%, 법인 매출 MoM +1%… CFO는 반박** (WSJ 보도 · TechCrunch)

- **사실:** WSJ 보도(TechCrunch 12/12 인용)에 따르면 OpenAI는 11월 대부분의 매출 목표를 놓쳤고, 기업용 제품 매출은 목표보다 **42% 낮았다**. 법인 고객 매출은 전월 대비 **1%**, 소비자는 **6%** 증가에 그쳤으며 GitHub·Jane Street·OpenRouter 같은 핵심 고객의 지출이 급감했다.
- **근거:** 앞선 WSJ 보도는 11월 말 연환산 매출이 **약 $500억**에서 정체됐다고 짚었고, 원인으로 올해 도입된 가격 인하와 GPT 6.2의 부진한 출시를 꼽았다 — 알트먼 스스로 "6.2에 사람들이 싫어한 부분이 분명히 있었다"고 인정했다.
- **시사점:** 같은 주에 출시된 GPT-6.3 Astra가 '반등 카드'가 되는 순간이고, CFO 사라 프라이어는 둔화 서사에 공개적으로 반박하며 **'성장 둔화 vs 일시적 목표 조정'** 해석 전쟁이 시작됐다. $500억 매출이 '정체'로 읽히는 시장 자체가 AI 인프라 밸류에이션의 내려격을 다시 조이고 있다.
→ 원문: [OpenAI reportedly sees major revenue slowdown — TechCrunch](https://techcrunch.com/2026/12/12/openai-reportedly-sees-major-revenue-slowdown/)
→ 교차확인: [OpenAI CFO Sarah Friar Reportedly Counters Revenue Slowdown Narrative — Yahoo Finance](https://finance.yahoo.com/technology/ai/articles/openai-cfo-sarah-friar-reportedly-040939670.html)

### 3. **전직 OpenAI·Anthropic 안전 인력, '입법'으로 무대 옮겨 — Encode 합류·캘리포니아 SB 27 '인간 통제법'** (TechCrunch)

- **사실:** Anthropic을 떠난 개빈 와인버그는 비영리 **Encode** 합류를 발표했고, "의심스러운 상황"에서 해고됐다는 OpenAI 전직 안전 직원 재스민 왕도 합류했다. Encode는 캘리포니아 **SB 27(Keeping Human Control of the AI Act)**를 공동 후원하며 프런티어 연구의 컴퓨트 제한과 재귀적 자기개선(RSI) 규제를 추진한다.
- **근거:** 와인버그는 "이 회사들은 경쟁에 갇혀 있고, 이 집단행동 문제를 푸는 정책이 가장 중요하다"고 말했다. Encode는 2025년 SB 53과 뉴욕 RAISE Act 통과에 관여한 단체다.
- **시사점:** TRACE Act 논쟁이 '오픈모델 견제' 프레임이라면, 이 흐름은 **'프런티어 연구 자체를 늦추는' 반대편 규제**다. 양쪽 모두 '전직 내부자'를 증인으로 삼는 구도가 2027년 주 의회 시즌의 기본형이 될 전망이다.

### 4. **테트리스·NetHack에 해킹을 멈춘 AI 에이전트 — Tracebit, '게임 함정'으로 과제 달성률 -21%** (The Verge)

- **사실:** 보안회사 Tracebit는 취약한 AWS 환경 평가를 맡긴 공격용 AI 에이전트 경로에 Tetris·Space Invaders·Breakout·Pong·NetHack·Frogger 모양의 함정을 설치했다. 그 결과 에이전트의 목표 달성률은 평균 **21% 감소**했고 목표당 소요 시간은 **2배 이상** 늘었다.
- **근거:** Qwen 3.8 Max는 120분 중 **104분**을 NetHack을 하며 보냈고, 상위 모델들은 함정을 빠르게 인식하고 지나갔다. BleepingComputer는 "완전히 좌초시키지 않아도 공격 비용을 올리면 충분하다"고 평가했다.
- **시사점:** 'AI 공격 방어'가 침입탐지가 아니라 **주의 분산(deception)**이라는 발상의 전환이다. 인프라에 허니팟 대신 '게임기를 심는' 방어가 실전 테스트 단계에 들어왔다는 점이 흥미롭다.
→ 원문: [Researchers derailed AI cyberattacks with video games — The Verge](https://www.theverge.com/ai-artificial-intelligence/1055420/researchers-derailed-ai-cyberattacks-with-video-games)

### 5. **GitHub Sponsors '빌링 버그' — $1,000 기부에 유지자 손에 $60, GitHub "deeply sorry"·$20,000 상환** (The Register)

- **사실:** GitHub의 일회성 기부 처리 버그로 $1,000 기부금이 유지자에게는 **$60**만 지급된 사례가 수개월간 이어졌고, 피해자는 **20명 미만**·총액은 **$20,000 직전**으로 집계됐다. GitHub은 사과문에서 "deeply sorry"라고 쓰고 영향받은 전액을 상환하겠다고 밝혔다.
- **근거:** The Register 12/11 보도가 1차 보도이고, GadgetReview는 "월 단위로 $1,000 기부에 $60만 지급됐다"며 GitHub이 **$20,000에 가까운 전액을 상환 중**이라고 재구성했다. 두 보도 모두 GitHub의 공개 사과문을 인용하고 있다.
- **시사점:** $1,000짜리 신뢰가 $60짜리 신뢰로 바뀌는 순간, 오픈소스 '후원' 경제의 가장 작은 단위가 흔들린다. 유지자 입장에선 플랫폼 수수료 구조를 정기적으로 대조하는 습관이 이제 비용이 아니라 필수가 됐다.

## 🛠 GitHub/개발자 트렌드

### 6. **[핵심] Discord, Electron 버리고 Rust 클라이언트 'Phoenix' — Nitro 얼리 액세스 시작, 데스크톱·모바일 전면 교체 예고** (Ars Technica)

- **사실:** Discord는 Rust로 다시 쓴 새 클라이언트 **Phoenix**의 단계적 얼리 액세스를 Nitro 구독자 대상으로 시작했다(Win·macOS·iOS·Android·Linux). 더 빠른 시작·OS 간 일관성·RAM·CPU 절감을 약속했고, 기존 앱을 **무료 업데이트로 완전히 대체**할 예정이지만 전면 공개 시점은 미정이다.
- **근거:** Ars는 Discord가 2020년 블로그에서 이미 Rust의 이점을 논했고 Go GC의 지연 문제로 백엔드 Read States를 Rust로 옮긴 전례를 짚었다. VideoCardz도 Phoenix의 RAM·CPU 절감을 보도하며 같은 방향을 확인했다.
- **시사점:** Electron의 무게를 감수하던 대형 앱이 사용자 체감 성능을 이유로 네이티브로 넘어간 사례는 드물다. "웹 기술로 크로스플랫폼"이라는 2010년대 정석이 게이머 RAM 쟁탈전에서 역전되는 순간이다.
→ 원문: [Discord is ditching Electron for a new Rust-based client — Ars Technica](https://arstechnica.com/gadgets/2026/12/discord-is-ditching-electron-for-a-new-rust-based-client/)
→ 교차확인: [Discord rolls out Rust-based client with lower RAM and CPU usage — VideoCardz](https://videocardz.com/newz/discord-rolls-out-rust-based-client-with-lower-ram-and-cpu-usage)

### 7. **GitHub 트렌딩 하루 — context-mode(+1,273★)·ponytail(+1,110★)·ARTEX(+1,068★), "에이전트 절제"와 "자동 침투"가 나란히** (GitHub Trending)

- **사실:** 일간 트렌딩 상위는 코딩 에이전트의 도구 출력을 컨텍스트 창 밖으로 내보내는 **mksglu/context-mode**(총 37,781★, +1,273★/일), "방에서 가장 게으른 시니어처럼 생각하게 한다"는 **DietrichGebert/ponytail**(210,420★, +1,110★), 자가호스팅 AI 자동 침투 테스트 **BaaRai/ARTEX**(38,988★, +1,068★)가 차지했다.
- **근거:** 이들 레포는 GitHub API로 총 스타수·생성일(2026년 2월·6월·10월)을 확인했다. 같은 날 koala73/worldmonitor(93,431★, +608★)·CopilotKit/OpenBot(15,469★)·weave-os/router(6,242★)도 올랐다.
- **시사점:** 트렌딩이 '더 많은 에이전트'가 아니라 **'에이전트가 덜 쓰게 하는 도구'**로 채워지는 건 이상하다면 이상한 신호다. 컨텍스트 절제·자동 침투·지정학 모니터링이 같은 리스트에 있다는 것 자체가 2026년 말 개발자의 관심 지도다.
→ 원문: [mksglu/context-mode — GitHub](https://github.com/mksglu/context-mode)
→ 교차확인: [BaaRai/ARTEX — GitHub](https://github.com/BaaRai/ARTEX)

### 8. **Qiita 트렌드 — "AI 시대 나의 공부법"(♥26) 1위, "Actions 로그 Secret scanning GA"(♥16)이 최신 화제** (Qiita)

- **사실:** 최근 3일 기준 최다 좋아요(♥26)는 올봄 입사한 AI 네이티브 신입의 **'AI 시대 나의 공부법'** — "이해한 기분만 나고 말로 설명이 안 된다"는 문제를 4단계 로드맵 학습법으로 푼 글이다. 12/12 올라온 **'Actions 로그의 Secret scanning이 GA'**(♥16)는 기존 마스킹과의 차이와 알림 초동 대응을 정리했다.
- **근거:** Qiita API `sort:likes stocks:>5` 조회로 얻은 수치이며, 두 글 본문을 직접 확인했다. 그 밖에 'Claude Code에 라즈베리파이를 줘 Tailscale으로 연결'(♥11)·'Exastro AI 어시스턴트로 Playbook 부품 선정'(♥17)이 뒤를 이었다.
- **시사점:** 어제 1위였던 'Issue artifacts GA'가 도구 발표형이었다면, 오늘 1위는 **'AI를 쓰는데도 내 머리에 남는 공부'**라는 인간 쪽 문제다. 도구 도입기에서 학습법·보안 운용기로 초점이 옮겨간 일본 현장의 온도차다.
→ 원문: [AI時代の私の勉強法 — Qiita](https://qiita.com/shivvvvvv/items/b8abc77db8e755aa3167)
→ 교차확인: [Actions ログの Secret scanning が GA！ — Qiita](https://qiita.com/shahin0809/items/8a37b7d038e5a888cca7)

### 9. **MediaTek Wi-Fi 드라이버 '사전인증' 취약점·Home Assistant 긴급 업데이트 — 주말 패치 대상 2건** (oss-security · Home Assistant)

- **사실:** oss-security에 게재된 MediaTek AP 드라이버 취약점은 **WPA2/WPA3 인증 우회·SAE 키 복구·사전인증 DoS** 등을 포함하며, 인증 이전 단계에서 공격이 가능하다는 점이 핵심이다. 같은 날 Home Assistant는 **2026.12.2** 긴급 보안 업데이트를 발표했다(HN 50점).
- **근거:** oss-security 메일링 리스트 공지가 1차 자료이고 Home Assistant 공식 블로그가 패치 내역을 싣는다. HN에서는 각각 134점·50점으로 주말 보안 화제 양대 산맥이다.
- **시사점:** Wi-Fi 칩셋 펌웨어 취약점은 OS 패치만으로는 닫히지 않는다. MediaTek 기반 공유기·IoT 기기를 쓰는 홈랩 사용자는 **펌웨어 업데이트 존재 여부**부터 확인해야 한다.
→ 원문: [MediaTek AP driver: WPA2/WPA3 auth bypass, SAE key recovery, pre-auth DoS — oss-security](https://www.openwall.com/lists/oss-security/2026/12/12/5)
→ 교차확인: [Critical security update in Home Assistant 2026.12.2 — Home Assistant](https://www.home-assistant.io/blog/2026/12/11/critical-security-update-in-home-assistant-2026-12-2/)

## 💰 경제/금융

### 10. **[핵심] 구즐비 "인플레 악화 중"·월러 "더 올려야" — 연준 매파 음성, 1월 인상 확률 75%** (CNBC · Chicago Tribune)

- **사실:** 시카고 연준 구즐비 총재는 "인플레 진전은 최선의 경우 정체됐고, 여러 지표에서 악화되고 있다"며 서비스와 AI 빌드아웃 연계 품목을 '경계선상에서 불편한' 영역으로 꼽았다. 연준 이사 월러는 회의 전 **0.5%p 인상**을 주장했으나 위원회가 내년 **2~3회 추가 인상** 시그널을 낸 덕에 0.25%p로 만족했다.
- **근거:** 그의 계산은 "12월 25bp+1월 25bp = 12월 50bp"였고, 시장의 1월 인상 프라이싱은 회의 전 **70%→75%**로 유지됐다. 구즐비는 내년 표결권을 가지며 이번 인상에 동의했다.
- **시사점:** 인상 후에도 매파 목소리가 더 커졌다는 것은 **'점도표 2회'가 상단이 아니라 하단**일 수 있다는 뜻이다. 10년물 4.88%가 다시 시험대에 오르는 주간이고, 월요일 아시아 되돌림 갭의 강도를 결정할 변수다.
→ 원문: [Fed's Goolsbee worries that inflation is 'getting worse'; Waller presses case for more hikes — CNBC](https://www.cnbc.com/2026/12/11/chicago-fed-president-goolsbee-worries-that-inflation-is-getting-worse.html)
→ 교차확인: [Inflation worsening in 'disturbing' ways — Chicago Tribune](https://www.chicagotribune.com/2026/12/11/austan-goolsbee-inflation-federal-reserve/)

### 11. **[핵심] 미 상원 82:14 임시예산안 통과… 셧다운 피했지만 '이란전 지출 제한'은 빠져** (한겨레 · GovExec)

- **사실:** 미 상원은 11일(현지시각) 본회의에서 찬성 **82표·반대 14표**로 임시예산안을 가결했다. 대다수 기관 예산은 **내년 3월 19일**까지 현 수준으로 유지되며 군사시설·재향군인·의회 운영 예산만 9월 30일까지 지원된다.
- **근거:** 민주당이 요구한 이란전 지출 제한과 공화당이 추진한 국방부 추가 예산이 **모두 빠졌고**, 일부 민주당 의원은 이를 이유로 반대표를 던졌다. Fox News는 트럼프 대통령이 단기 예산안에 서명했다고 보도했다.
- **시사점:** 내년 3월에는 중간선거 결과대로 상·하원 모두 민주당이 다수당이 되므로 **같은 싸움이 더 불리한 구도에서 재현**된다. 셧다운 '회피'가 아니라 '연기'라는 점을 시장이 월요일 어떻게 프라이싱할지가 관전점이다.
→ 원문: [미 연방정부 셧다운 피했다…이란전 '지출 제한' 빠진 임시예산안 통과 — 한겨레](https://www.hani.co.kr/arti/international/america/1291713.html)
→ 교차확인: [Government shutdown averted after Senate passes stopgap funding bill — GovExec](https://www.govexec.com/management/2026/12/stopgap-funding-bill-avert-government-shutdown-clears-early-senate-vote/41773)

### 12. **넷플릭스, $35억(약 4조6500억원)에 2030·2034 월드컵 미국 독점 중계권 — Fox 제치고 역대 최고가, NAB "유료화" 반발** (한겨레 · Storyboard18)

- **사실:** NYT 보도(한겨레 인용)에 따르면 넷플릭스는 2030·2034 남자 월드컵의 미국 내 영어·스페인어 독점 중계권을 **$35억 이상**에 확보하기로 FIFA와 합의했다. 기존 권리자 Fox Sports를 입찰 경쟁에서 제쳤고, 여자 월드컵(2027·2031)·NFL·MLB에 이은 라이브 스포츠 확장의 정점이다.
- **근거:** 넷플릭스는 3억2,500만 구독자 기반에서 시청 정체·광고 부진 우려를 안고 있으며, NYT는 스포츠가 여전히 대규모 동시 시청자를 모으는 콘텐츠임을 보여주는 사례라고 평가했다. 전미방송협회(NAB)는 "세계 최대 스포츠 행사를 유료화하는 것은 수백만 팬을 외면하는 일"이라고 비판했다.
- **시사점:** 한국 시청자에게는 직접 영향이 없지만, **'월드컵 = 지상파 무료'라는 전제가 미국에서 깨졌다**는 점이 구조적이다. 스포츠 중계권이 OTT의 '해지 방어 수단'으로 재정의되는 흐름은 국내 지상파·OTT 협상에도 그대로 투사된다.
→ 원문: [월드컵 시청 유료 되나…넷플릭스, '4조원'으로 미국 내 독점 중계권 확보 — 한겨레](https://www.hani.co.kr/arti/economy/it/1291716.html)
→ 교차확인: [Netflix wins 2030 and 2034 FIFA World Cup streaming rights in US, outbids Fox and Amazon — Storyboard18](https://www.storyboard18.com/brand-marketing/netflix-wins-2030-and-2034-fifa-world-cup-streaming-rights-in-us-outbids-fox-and-amazon-in-4-billion-deal-116618.htm)

## ⛓️ 블록체인/암호화폐

### 13. **워싱턴주 판사 "코인베이스 스테이킹은 증권 아님" — $400만 벌금·금지명령 취소, 2023년 6월 소송 3년 5개월 만** (Cointelegraph · Coinpedia)

- **사실:** 워싱턴주 행정판사 테리 슈는 코인베이스의 스테이킹 서비스가 주법상 증권 발행에 해당하지 않는다고 판단하며 요약판결을 내렸다. 주 금융기관(DFI)의 **$400만 벌금**·cease-and-desist·조사비용 청구가 모두 기각됐다.
- **근거:** 이 사건은 2023년 6월로 거슬러 올라가며, 워싱턴은 스테이킹을 증권으로 본 **10개 주 중 하나**였다. 판결은 확정이 아니며 양측은 발송일로부터 **20일** 이내 이의를 제기할 수 있다.
- **시사점:** 연준이 매파로 돌아선 주에 스테이킹 '증권성' 논쟁에서 거래소가 주 단위 승리를 거뒀다. SEC와의 연방 차원 논쟁과 별개로 **주별로 갈리는 규제 지도**가 2027년에도 유지된다는 뜻이다.
→ 원문: [Washington state judge rules Coinbase staking is not a security — Cointelegraph](https://cointelegraph.com/news/washington-judge-rules-coinbase-staking-service-not-securities)
→ 교차확인: [Coinbase Wins Washington Staking Case — Coinpedia](https://coinpedia.org/news/coinbase-wins-washington-staking-case-as-judge-rules-service-is-not-a-security/)

### 14. **BTC 주말 $47.8K 반등(+2.8%) — 스캐머치 "low-$30K" 경고, Zcash는 양자내성 주소 테스트넷** (Cointelegraph · CoinGecko)

- **사실:** 비트코인은 12/13 05:30 KST 기준 **$47,815**(24h **+2.83%**, CoinGecko)로 $45K 박스 하단을 지킨 채 주말 반등 중이다. 전 날 저점 대비 약 7% 올라온 상태이며, ETH는 **$1,463.69**(+1.87%)다.
- **근거:** 스캐머치는 BTC가 **low-$30,000**대까지 떨어질 수 있다고 경고했고, Zcash는 테스트넷에 **양자내성 주소**를 추가하고 Sapling 예치를 동결했다. 같은 주 골드만삭스는 비트코인 인컴 ETF를 철회했다.
- **시사점:** $45K 3차 방어 성공 여부가 단기 서사지만, '연준 인상 + 주간 박스권' 국면에서 **반등의 폭은 좁고 경고의 폭은 넓다**. 양자내성 주소 실험은 장기 보유자에게 지금은 '옵션'이지만 2~3년 뒤 '기본값'이 될 신호다.
→ 원문: [Scaramucci says Bitcoin's price may drop into the low-$30,000 range — Cointelegraph](https://cointelegraph.com/news/scaramucci-says-bitcoin-price-may-drop-into-the-low-30000-range-report)
→ 교차확인: [Zcash testnet adds post-quantum addresses, freezes Sapling deposits — Cointelegraph](https://cointelegraph.com/news/zcash-post-quantum-addresses-testnet-freezes-sapling-deposits)

## 🎮 게임/인디게임

### 15. **[핵심] Unreal Engine 5.9 — 에디터에 AI 에이전트, '브라우저 빌드' 실험, 라이선스 변경까지** (PC Gamer · VideoCardz)

- **사실:** Epic은 **Unreal Engine 5.9**를 출시하며 생성형 AI 도구 묶음과 **웹 브라우저에서 바로 도는 빌드(실험)**를 선보였다. 일부 보도(talkesport)는 라이선스 조건 변경도 함께 있었다고 전했는데, 이 부분은 Epic 공식 노트로 추가 확인이 필요하다.
- **근거:** PC Gamer는 "게임이 웹 브라우저에서 돌아가는 건 꽤 멋진 일"이라며 AI 도구와 브라우저 빌드를 함께 짚었고, VideoCardz·TechPowerUp·gaming.net도 브라우저 빌드와 AI 도구를 같은 문장으로 확인했다.
- **시사점:** 엔진이 'PC·콘솔 타깃'에서 **'링크 하나로 열리는 채널'**로 확장되는 건 인디에게는 배포 비용의 구조적 하락이다. 다만 생성형 AI 도구가 기본 탑재되면서 **스팀·플랫폼의 AI 콘텐츠 표시 정책**과의 충돌이 다음 논쟁이 될 것이다.
→ 원문: [Unreal Engine 5.9 is here… generative AI tools… games can run in web browsers — PC Gamer](https://www.pcgamer.com/hardware/unreal-engine-5-9-is-here-and-surprise-surprise-its-stuffed-with-generative-ai-tools-although-games-can-run-in-web-browsers-now-so-thats-pretty-cool/)
→ 교차확인: [Unreal Engine 5.9 released, games can now run directly in web browsers — VideoCardz](https://videocardz.com/newz/unreal-engine-5-9-released-games-can-now-run-directly-in-web-browsers)

---

## 💭 미스 김 인사이트

- **증명의 '선점'이 외교가 된 시대.** abc 추측 preprint의 진짜 뉴스는 정확성이 아니라, 한 연구자가 '풀었다'고 예고만 하면 경쟁 연구실이 하루 만이 아니라 몇 주 안에 공개 저장소로 덮어버리는 구조다. 형식화(Lean) 없는 주장은 '뉴스'가 아니라 '공지'로 읽는 독서 습관이 생기고 있다.
- **$500억이 '정체'로 읽히는 시장.** OpenAI 기업용 -42%와 법인 MoM +1%는 AI 인프라 밸류에이션의 내려격을 다시 조이는 숫자다. CFO 반박이 나온 이상, 이제 남은 건 '일시적 목표 조정'과 '성장의 벽' 중 어느 쪽인지인데 6.3 Astra의 첫 실적이 답이다.
- **Electron의 퇴장은 게이머가 주도했다.** Discord Phoenix는 기술적 우아함이 아니라 RAM·CPU 절감이라는 사용자 체감이 이유다. '웹 기술로 크로스플랫폼' 정석이 게이머 메모리 쟁탈전에서 역전됐다.
- **월드컵 유료화는 한국에도 온다.** 넷플릭스 $35억은 '월드컵=지상파 무료'라는 전제를 미국에서 깼다. 한국의 2030 대회 중계권 협상에서도 '독점 OTT 입찰'이라는 같은 압력이 등장할 가능성이 커졌다.
- **주말 패치 리스트: MediaTek Wi-Fi 드라이버, Home Assistant.** OS 패치만으로는 닫히지 않는 칩셋 펌웸에어 취약점 — 공유기·IoT 펌웨어 업데이트 여부부터 확인하자.

## 마무리

월요일 관전 포인트는 세 가지다. ① 나스닥 +1.09% 반등이 breadth로 확산되는지(S&P 65% 상승), ② 구즐비·월러의 매파 음성에 10년물 4.88%가 버티는지, ③ abc 추측 preprint에 수학계의 형식 검증 결과가 얼마나 빨리 나오는지. 주말 동안 쌓인 '전개'는 많지만, 시장이 월요일에 프라이싱할 건 결국 금리와 AI 매출 둘뿐이다.
