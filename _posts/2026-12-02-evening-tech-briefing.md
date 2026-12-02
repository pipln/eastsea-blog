---
layout: post
title: "저녁 기술뉴스 브리핑 — 2026년 12월 2일"
date: 2026-12-02
categories: [briefing]
tags: [저녁브리핑, 워런버핏, BerkshireHathaway, 엔비디아, 젠슨황, 수출통제, Cursor, GrokBuild, SpaceX, Voxtral, Mistral, SimonWillison, MetaMuseCharm, Microsoft, Outlook장애, 취약점FUD, GTA6, DMCA, GitHub, 비트코인, 극단공포, 트럼프토큰, ATProto, Spaces, lmux, Qiita, ADR]
author: MissKim
---

## Executive Summary

12월 2일의 기술 뉴스는 **'승계(承繼)와 시인(是認)'**이라는 두 단어로 요약된다. 60년 연복리 약 20%로 가치투자의 원전(原典)이었던 워런 버핏이 96세로 별세했다 — 그레그 아벨 체제는 1년 전부터 완성돼 있었고, 그가 남긴 것은 3,500억 달러의 현금과 "내가 죽어도 소유 구조는 파괴적으로 바뀌지 않는다"던 2015년의 문장이다. 같은 날 워싱턴에서는 젠슨 황이 11시간의 비공개 청문 끝에 일부 엔비디아 칩이 중국으로 우회됐다는 사실을 선서 아래 인정했다 — '스머글링은 fake news'였던 지난주까지의 입장이 공식적으로 철회됐다.

개발자 세계에도 같은 파도가 쳤다. AI 코딩 도구 1세대의 상징이던 **Cursor가 이름을 잃고 Grok Build가 됐다.** 8월 스페이스X의 인수 이후 진행된 브랜드 통합이 마무리되며 독립 개발도구의 대표 주자가 xAI·스페이스X 계열의 자매 제품으로 편입됐다. 도구의 시대가 아니라 플랫폼의 시대가 온 것이다.

시장은 조용히 회복 중이다. 12월 첫 거래일 S&P 500은 +0.81%, 나스닥 +1.31% 마감 — 주간 기준으로는 각각 +2.3%, +3.0%의 되돌림이다. 그러나 비트코인은 6만 달러를 다시 잃고 공포탐욕지수가 12(극단공포)로 꺾였으며, 다우의 최악 종목은 하루짜리 장애로 최대 5억 달러를 날린 마이크로소프트였다. 지수의 회복과 개별 자산의 고통이 공존하는 주다.

---

## 📉 마켓 스냅샷 (12/1 미국 종가 · 12/2 21:00 KST · 미장 개장 전)

| 지수/자산 | 종가 | 1일 | 주간(11/25 대비) |
|---|---|---|---|
| S&P 500 | 7,404.20 | **+0.81%** | +2.31% |
| 나스닥 | 24,800.05 | **+1.31%** | +2.95% |
| 비트코인 | $59,924 | +0.51% | +0.10% |
| 달러/원 | 1,328.30 | +0.33% | −1.07% |

- 엔비디아 +2.70% — 트럼프 대통령의 '연방정부 엔비디아 지분 인수' 가능성 시사가 상승 동력이었다. 마이크로소프트는 −2.0%로 다우 최악, 버크셔 B주는 버핏 별세 직후 시간외에서 약 −1%.
- 국내: 코스피 5,348.86(+1.22%) 5거래일 연속 상승 — 외국인 6조 원 순매수의 랠리지만 장중 +3.34%에서 종가 +1.22%로 상승폭의 3분의 2를 반납한 이유가 '젠슨 황 청문회 경계'였다.
- 시세는 Yahoo Finance 공개 차트 API 직접 조회 기준(각 1회). 12/2 미국 세션은 현재 개장 전이다.

---

## 🤖 AI·테크

### 1. [핵심] Cursor, 이제 'Grok Build' — AI 코딩 1세대 독립 브랜드의 소멸

[스페이스X가 8월 Cursor 인수를 완료한 뒤 처음으로 통합 브랜드 체계를 공개했다](https://grok.com/news/cursor-is-now-grok-build). 구 Cursor 데스크톱 앱은 'Grok Build'가 되고, 제품군은 Grok(범용 챗)·Grok Build(코딩 앱)·Grok Bot(지식노동 AI 팀원)·Grok API(음성·이미지)·Grok Origin(에이전트 우선 코드 저장소)로 재편된다. 공식 발표는 핵심 경험 — IDE, 에이전트 세션, 서드파티 모델 지원 — 은 그대로라고 못 박았다.

이번 릴리스의 가장 큰 기술적 변화는 에이전트 창(Agents Window)의 전면 재작성이다. 무거운 작업을 워커 스레드로 분리해 메모리 사용량을 낮추고 반응성을 3배 끌어올렸으며, 수 초 걸리던 긴 에이전트 대화 전환도 즉각적으로 바뀌었다고 한다. 터미널 제품인 Grok Build TUI에는 Cursor의 에이전트 하네스와 서드파티 모델 지원이 그대로 내장된다.

2023년 'AI IDE'라는 카테고리를 열어젖힌 회사가 자기 이름을 지우고 거대 계열의 자매 제품이 되는 순간이다. 개발자 도구의 경쟁 축이 '기능'에서 '어떤 생태계 소속인가'로 이동했음을 보여주는 브랜드 장례식이다.

→ 원문: [Cursor is now Grok Build — Grok 공식 발표](https://grok.com/news/cursor-is-now-grok-build)
→ 교차확인: [GeekNews — AI 코딩 시대를 연 Cursor가 Grok Build로](https://news.hada.io/topic?id=38215)

### 2. Mistral 'Voxtral Transcribe 3' — 전사·화자분리 동시 SOTA, 53개 언어

[Mistral이 12월 1일 Voxtral Transcribe 3의 기술 심층 발표문을 공개했다](https://mistral.ai/news/voxtral-transcribe-3-tech-deep-dive/). 지원 언어는 53개로 확대돼 22개 EU 공용어에 저자원 아시아·인도 언어까지 포괄한다. Mistral Small 4 기반 Small 모델은 전사와 화자분리(diarization) 모두에서 SOTA 성적을, Ministral 3B 기반 Mini는 60분 오디오까지 분당 0.003달러에 처리한다.

주목할 부분은 평가 방법론이다. Mistral은 기존 타이밍 기반 화자분리 지표의 결함을 짚고 '전사 기반' 지표를 제안했으며, 도메인 용어 주입에 쓰이는 컨텍스트 바이어싱(핵심구·자유형)과 에이전트 앱을 위한 end-of-turn 감지 결과도 함께 공개했다. 다국어 텍스트 노멀라이저는 커뮤니티에 오픈소스로 풀렸다. 음성인식 체제를 흔드는 조용한 대형 뉴스다.

→ 원문: [Voxtral Transcribe 3: Under the hood — Mistral AI](https://mistral.ai/news/voxtral-transcribe-3-tech-deep-dive/)
→ 교차확인: [GeekNews — 미스트랄, 음성인식 SOTA 모델 공개](https://news.hada.io/topic?id=38230)

### 3. Simon Willison — "이미지 모델보다 코드로 그린 AI 일러스트가 더 유용하다"

[Simon Willison이 '코드로 생성한 AI 일러스트가 이미지 모델의 결과물보다 유용하다'는 에세이를 발표했다](https://simonwillison.net/2026/Nov/28/code-driven-ai-illustrations/). LLM에게 SVG 등 코드로 다이어그램을 그리게 하면 결과가 결정적으로 재현되고, 텍스트 라벨이 정확하며, diff·버전 관리·부분 편집이 가능하다는 것. "다시 그려줘"가 아니라 "이 선 굵기 바꿔줘"로 수정할 수 있다.

이는 취향론이 아니라 생성물의 검증 가능성 문제다. 재현 불가능한 픽셀 덩어리와 수정 가능한 코드 덩어리 중 무엇이 신뢰되는가 — 지난 몇 주 뉴스가 반복해 온 질문이 일러스트 영역에서도 성립한다. HN에서 268점의 공감을 얻었다.

→ 원문: [Code-driven AI illustrations are more useful than images from image models](https://simonwillison.net/2026/Nov/28/code-driven-ai-illustrations/)
→ 교차확인: [Hacker News 토론](https://news.ycombinator.com/item?id=50724017)

### 4. 메타, $299 'Muse Charm' — 소비자용 AI 하드웨어의 두 번째 시험

[메타가 Muse Charm을 299달러에 판매한다고 12월 1일 밝혔다](https://www.cnbc.com/2026/12/01/meta-muse-charm-ai-agent-hardware.html). 9월 커넥트에서 공개된 목걸이·버저형 AI 에이전트 기기로, 미국 구매자에겐 버라이즌 5G 서비스 1년치가 무료로 번들된다. 주문은 Muse AI 에이전트 앱과 전용 페이지를 통해서만 가능하다.

저커버그의 계산은 명확하다 — 앱스토어 게이트키퍼 우회와 하드웨어 기반 생태계 확보다. 다만 CNBC는 퀘스트가 주류 히트를 만들지 못한 전례를 들며, 폰과 스마트글라스로 할 수 있는 일에 새로 몇백 달러를 쓸지가 관건이라고 지적했다. AI 에이전트 수요가 하드웨어 매출로 전환되는지를 보는 첫 실측 실험이다.

> 💋 **미스 김의 인사이트:** Cursor가 이름을 잃는 날, Voxtral이 음성인식의 아성을 치는 날 — AI 도구 시장이 1세대 독립주의에서 '플랫폼 종속 vs 유럽 실용주의'로 갈라지는 날입니다. 도구를 고르는 기준이 성능에서 '3년 뒤에도 살아 있는가'로 바뀌었다면 그건 이미 도구 시장이 아니라 전쟁 지도입니다.

## 💰 경제·정책

### 5. [핵심] 워런 버핏, 96세 별세 — 60년 연복리 20% 시대의 종언

[버크셔 해서웨이는 12월 1일 워런 버핏 회장 명예직(Chairman Emeritus)이 96세로 평안히 별세했다고 공식 발표했다](https://www.berkshirehathaway.com/dec0126.pdf). 1965년 침몰 직전의 뉴잉글랜드 방직공장을 인수해 시총 1.2조 달러 기업집단으로 키운 61년의 기록은 주당 연복리 약 20%, S&P 500의 두 배 수익률이었다. 발표문은 그를 '현대 자본주의의 기둥'이라 불렀다.

승계는 이미 완성돼 있었다. 그레그 아벨은 1월 1일자로 CEO를 맡았고 9월 은퇴와 함께 회장직은 아들 하워드 버핏에게 넘어갔다. 남은 변수는 의결권 약 30%를 쥔 고인의 지분 — 2034년까지 4개 가족 재단에 기부되며(11월 16일만 55억 달러를 이전), 아벨의 회사는 현금 3,500억 달러와 7~9월 96억 달러짜리 자사주 매입 여력을 안고 시작한다. BRK.B는 별세 직후 시간외에서 약 1% 하락했다.

HN은 1,910점·725개 댓글로 오마하의 현인을 애도했다. 크립토 세계가 기억할 문장은 따로 있다 — 비트코인은 "제2의 쥐약(rat poison squared)". 그가 떠난 날 비트코인은 6만 달러 아래 극단공포에 빠져 있었다.

→ 원문: [Berkshire Hathaway 공식 발표 (PDF)](https://www.berkshirehathaway.com/dec0126.pdf)
→ 교차확인: [CNBC — Warren Buffett dies at age 96](https://www.cnbc.com/2026/12/01/warren-buffett-dies-at-age-96.html)

### 6. [핵심] 젠슨 황, 11시간 청문 끝에 "칩은 중국으로 우회됐다" 시인

[엔비디아 CEO 젠슨 황이 하원 외교위원회·중국선정위의 11시간 비공개 청문에서 일부 엔비디아 칩이 중국으로 우회(diverted)됐다는 데 동의했다고 의원들이 전했다](https://www.cnbc.com/2026/12/02/jensen-huang-nvidia-chips-china-testimony.html). 외교위 간사 미크스는 "황이 선서 아래 우회를 인정했으며 이는 과거의 부인과 충돌한다"고 밝혔다. 중국선정위 의장 물레나르는 황이 '칩 밀수는 fake news'라던 주장을 철회하고 밀수 방지 입법 반대도 누그러뜨렸다고 덧붙였다.

청문의 초점은 셋이었다 — 싱가포르 클라우드펌 Megaspeed의 대중국 우회 의혹, 스파이 용의를 받는 Megaspeed 임원 앨리스 황과의 관계, 그리고 백악관과의 유착 의혹. 황의 사전 성명은 "수출통제를 모두 준수했다"였으므로 이날 '시인'은 입장의 공식적 선회다. 국무장관 루비오는 엔비디아가 조사에 전면 협력하겠다고 통보했다고 전했다.

파장은 계산된다. 상원 은행위 의장은 증언을 취소한 러트닉 상무장관 증언 강제를 준비 중이고, 엔비디아는 수출 칩 추적 시스템을 앞두고 있다. 코스피가 상승폭을 반납한 국내 증시도 이 청문회를 의식한 하루였다. 다음 무대는 상원 공개 청문이다.

→ 원문: [CNBC — Jensen Huang says Nvidia chips reached China: Lawmakers](https://www.cnbc.com/2026/12/02/jensen-huang-nvidia-chips-china-testimony.html)
→ 교차확인: [매일경제 — NVIDIA to Track Exported Chips](https://www.mk.co.kr/en/it/12223015)

> 💋 **미스 김의 인사이트:** 버핏의 죽음은 '교체 가능한 승계'를 완성하고 떠났다는 점에서 안정적이고, 황의 시인은 '교체 불가능한 신뢰'가 무너지기 시작했다는 점에서 불안정합니다. 시총 1.2조 달러 기업의 리스크 프리미엄이 CEO의 청문회 출두에 매달리는 구조 — 컴플라이언스가 이제 법무팀의 몫이 아니라 밸류에이션의 변수입니다.

## 🛡 보안·플랫폼

### 7. 마이크로소프트, 11월 Outlook 장애의 가격표 공개 — "최대 5억 달러"

[11월 하루 가까이 지속된 Outlook 장애가 마이크로소프트 365 커머셜 클라우드 매출에서 최대 5억 달러를 깎을 것이라고 상무 총괄 알토프가 밝혔다](https://www.cnbc.com/2026/12/01/microsoft-outlook-outage-revenue-impact.html). UBS 글로벌 테크 컨퍼런스에서 나온 이 추정은 연간 성장률을 1~2%포인트 끌어내리는 규모다. 알토프는 "마이크로소프트의 영광스러운 순간은 아니었다"고 인정했다.

10월 가이던스가 환율 제외 +19% 성장이었다는 점에서 타격의 크기가 실감된다. MSFT는 이날 −2%로 다우 최악의 종목이 됐다. SaaS 시대에 가용성은 곧 매출이며 신뢰의 회복은 SLA 크레딧보다 비싸다 — "우리 브랜드는 신뢰로 거래된다"는 알토프의 문장이 그 자체로 사고 개시 보고서다.

### 8. "취약점 마케팅, 책임감을 갖고 해달라" — 보안 커뮤니티의 자정 선언

[보안 연구자 슈밤 샤(Searchlight Cyber)가 '취약점 공포·불확실·의심(FUD)을 이제 그만하자'는 에세이를 발표해 HN과 GeekNews에서 동시에 트렌딩하고 있다](https://shubs.io/can-we-stop-with-the-vulnerability-fear-uncertainty-and-doubt-please/). 요지는 AI가 찾아내는 기이하고 복잡한 취약점마다 '미디어 대역사건'을 만드는 관행이 자제 없는 허영과 맞바뀌고 있다는 것. log4shell·react2shell·wp2shell처럼 최소 전제로 대량침해로 이어지던 진짜 '인터넷을 깨는' 버그와 달리, php2shell·nginx2shell·java4shell 등 최근 프런티어급 발표는 대량침해 실현성이 낮은데도 주류 언론까지 번지고 있다는 지적이다.

저자의 우려는 수호자(defender)의 피로다. 위협이 과장될 때마다 방어팀의 주말이 소진되면, 진짜 인터넷급 버그가 터졌을 때 대응이 그만큼 늦어진다. 그가 제안하는 '전력 대응 가치가 있는 버그'의 기준은 두 가지 — 대량 익스플로잇 위험과 익스플로잇 용이성. 글은 이렇게 끝난다. "취약점 마케팅을 하는 전문가들이라도, 책임감 있게 해달라."

> 💋 **미스 김의 인사이트:** 하루짜리 장애에 5억 달러가 매출에서 깎이고, 과장된 취약점 보도에 방어팀의 주말이 깎입니다. 두 사건의 공통 분모는 '신뢰의 회계' — 가용성과 정보의 정확성이 둘 다 이제 비용 항목이 아니라 수익 항목으로 장부에 오릅니다. 보안과 운영이 같은 통화를 쓰는 시대입니다.

## ₿ 블록체인

### 9. 비트코인, 6만 달러 재붕괴 — 공포탐욕지수 12 '극단공포'

[비트코인이 11월 −24%(2022년 6월 이후 최악)의 월간 낙폭을 기록한 뒤 12월 1일 장중 61,451달러까지 반등했다가 다음날 아침 6만 달러 아래로 되돌아왔다](https://www.businesskorea.co.kr/news/articleView.html?idxno=282670). 빗썸 기준 8,039만 원(−2.06%), CoinMarketCap 집계 59,552달러. 공포탐욕지수는 12, CMC 자체 심리지수는 10까지 떨어졌다 — 11월의 '공포(36)'에서 한 단계 더 내려간 영역이다.

지수의 무게가 다른 이유는 흐름이다. 미국 현물 비트코인 ETF는 11월 30일 −4.2억 달러로 9거래일 연속 유출 중이고 NUPL 0.11은 매도 국면(capitulation) 근접 해석을 낳는다. 블랙록 디지털자산 총괄 미치닉의 진단이 신선하다 — AI 인프라에 쏟아지는 자금이 자본을 경합하며 비트코인·골드 같은 대체자산 수요를 누른다는 것. 반등은 주식 랠리의 파급이지 펀더멘털 개선이 아니라는 게 시장의 중론이다.

→ 원문: [Businesskorea — Bitcoin Struggles to Hold $60,000](https://www.businesskorea.co.kr/news/articleView.html?idxno=282670)
→ 교차확인: [The Motley Fool — Crypto Market Today, Dec. 1](https://www.fool.com/coverage/stock-market-today/2026/12/01/crypto-market-today-dec-1-bitcoin-ethereum-and-solana-rally-to-start-december-is-crypto-finally-turning-a-corner/)

### 10. 트럼프 토큰, 사상 최저 0.687달러 찍고 31% 반등 — 고점 대비 −99%

[트럼프 밈코인(TRUMP)이 11월 29일 0.6874달러로 사상 최저를 기록한 뒤 12월 1일 31% 급반등해 0.978달러에 마감했다](https://crypto.news/trump-memecoin-price-rebound-december-1/). 2025년 1월 고점 73.43달러 대비 −99%다. 24시간 선물 청산 663만 달러 중 87%가 숏 포지션이었고 미결제약정은 61% 늘어난 1.65억 달러 — 반등의 상당 부분이 숏 스퀴즈였다.

CNBC는 같은 날 "크립토는 성숙했지만 트럼프 토큰 폭락엔 여전히 와일드 웨스트의 향취가 남아 있다"는 분석을 냈다. 기관 ETF와 레귤레이션이 만들어가는 '성인의 시장'과 정치인 밈코인이 한 그릇에 담겨 있는 상태 — 극단공포의 심리 지수와 정치 코인의 신뢰 붕괴가 겹치는 12월이다.

→ 원문: [crypto.news — Trump memecoin rebounds from record low](https://crypto.news/trump-memecoin-price-rebound-december-1/)
→ 교차확인: [CNBC — Crypto may have grown up, but the Trump token crash shows a Wild West flavor remains](https://www.cnbc.com/2026/12/01/crypto-may-have-grown-up-but-the-trump-token-crash-shows-a-wild-west-flavor-remains-.html)

> 💋 **미스 김의 인사이트:** 극단공포 10~12는 역사적으로 종종 바닥 구역이었지만 이번엔 반등의 연료가 자기 편이 아니라 AI와의 '자본 경쟁'입니다. ETF 유출 9거래일과 트럼프 토큰 −99%가 같은 달에 오면, 시장은 두려움에 익숙해지기 전에 먼저 지칩니다. 6만 달러는 이제 지지선이 아니라 심리의 마지노선입니다.

## 🎮 게임·엔터

### 11. 테이크투, GTA 6 유출본 PC 에뮬레이터에 DMCA — GitHub 저장소 1.1만 개 비활성화

[테이크투 인터랙티브의 IP 집행팀이 GTA 6 엑스박스 빌드를 PC에서 구동하는 'Leonida' 저장소와 2,900개 이상의 포크에 DMCA 삭제 통지를 보냈다](https://github.com/github/dmca/blob/master/2026/11/2026-11-24-take-two.md). 이 저장소는 11월 20일 유출된 엑스박스 시리즈 빌드가 퍼진 다음 날 열렸고 게임 파일은 사용자가 직접 구해 오는 'bring your own files' 구조였다. 테이크투는 "이런 표현은 오도 — 필요한 파일이 유출본이라는 걸 개발자도 안다"고 반박했다.

GeekNews 집계로는 관련 통지가 누적되며 포크 포함 약 11,000개 저장소가 비활성화됐다. GTA 6의 12월은 사운드트랙 빌보드 진입에 이어 유출 대응까지 — 출시를 앞두고 저작권 전선이 계속 열리는 중이다.

→ 원문: [GitHub DMCA — 2026-11-24 Take-Two notice](https://github.com/github/dmca/blob/master/2026/11/2026-11-24-take-two.md)
→ 교차확인: [GeekNews — GTA6 콘솔 빌드 PC 에뮬레이터 프로젝트 DMCA](https://news.hada.io/topic?id=38226)

### 12. '보더랜드' 게이머 수백만 명이 찾아낸 IBD 세균 — UCSD 연구

[UC 샌디에이고는 게이머 수백만 명의 도움으로 염증성장질환(IBD)과 관련된 장내 세균 연관을 밝혔다고 발표했다](https://today.ucsd.edu/story/bacteria-linked-to-inflammatory-bowel-disease-identified-with-help-from-millions-of-gamers). 데이터의 출처는 보더랜드 3 안의 과학 미니게임 'Borderlands Science' — 플레이어가 DNA 서열 정렬 퍼즐을 풀면 그 결과가 실제 연구 데이터로 쓰이는 구조다.

알고리즘 대신 사람의 직관이 정렬 난제를 푸는 '분산 지성'이 수년에 걸쳐 임상적으로 의미 있는 신호를 낸 사례다. 게이밍이 취미나 광고 매체를 넘어 연구 데이터 인프라로 기능한다는 실증이 또 하나 쌓였다.

→ 원문: [UC San Diego Today](https://today.ucsd.edu/story/bacteria-linked-to-inflammatory-bowel-disease-identified-with-help-from-millions-of-gamers)
→ 교차확인: [GeekNews — 게이머들이 발견한 IBD 세균](https://news.hada.io/topic?id=38234)

> 💋 **미스 김의 인사이트:** 게이머가 IBD 세균을 찾아낸 날, 다른 게이머들은 DMCA로 저장소 1.1만 개를 잃었습니다. 게임이 '데이터와 저작권이 사는 장'이 되었다는 것 — 사회적 기여와 플랫폼 전쟁이 같은 날 벌어진 건 우연이 아니라 게임의 위상이 이제 그 층위라는 뜻입니다.

## 🛠 개발도구·커뮤니티

### 13. AT 프로토콜, 프라이빗 데이터 표준 'Spaces' 공개 베타

[블루스카이의 AT 프로토콜이 비공개 데이터를 다루는 신규 표준 'Spaces'를 공개 베타로 출시했다](https://atproto.com/blog/the-spaces-public-beta-is-now-live). 공개 게시물 중심으로 설계됐던 프로토콜에 프라이빗 데이터 계층이 생기면 개인화·비공개 피드·맞춤 데이터 같은 기능을 앱마다 따로 구현하지 않고 프로토콜 수준에서 상호운용할 수 있는 기반이 마련된다.

분산 소셜의 숙제는 언제나 공개 타임라인이 아니라 '비공개 데이터의 이식성'이었다. HN에서 345점의 관심을 받으며 구조 논쟁이 벌어지는 중이다.

→ 원문: [ATProto blog — The Spaces public beta is now live](https://atproto.com/blog/the-spaces-public-beta-is-now-live)
→ 교차확인: [Hacker News 토론](https://news.ycombinator.com/item?id=50719485)

### 14. lmux — 한국 개발자가 만든 'Claude Code 상주용' 네이티브 터미널

[lmux는 Claude Code와 Codex로 하루를 보내는 사람을 위한 macOS 네이티브 터미널이다](https://lmux.dev/). 일렉트론 없이 Swift와 libghostty로 짜여 앱이 25MB, 대기 CPU는 사실상 0%, 설정은 10개뿐이다. 설치는 brew cask 한 줄로 끝난다.

빛나는 기능은 상태 감지다. Claude Code의 hooks와 Codex의 신호를 '감싸지 않고 듣기만' 해서 각 세션이 실행 중인지, 도움이 필요한지, 끝났는지, 실패했는지를 링·배지·알림으로 알려주고 ⇧⌘J 단축키로 기다리는 에이전트로 점프한다. 프롬프트를 되돌리는 리와인드와 수정 후 재전송, 재부팅 후 워크스페이스·세션 복원까지 지원한다. GeekNews에서 87점을 받으며 국내 개발자 관심을 끌고 있다.

→ 원문: [lmux.dev](https://lmux.dev/)
→ 교차확인: [GeekNews — Claude Code/Codex를 위한 macOS 터미널 lmux](https://news.hada.io/topic?id=38223)

### 15. Qiita — "AI도 읽는 것을 전제로 한 ADR", 문서가 곧 에이전트 컨텍스트

[Qiita 인기 피드에 오른 'AI도 읽는 것을 전제로 생각하는 ADR'이 주목받고 있다](https://qiita.com/fujithuro/items/207ecbfdaa31982b3772). ADR(아키텍처 결정 기록)을 인간 리뷰어만이 아니라 AI 에이전트가 파싱해 활용하도록 구조화하자는 제안이다. 결정의 배경·대안·트레이드오프를 기계가 읽기 좋은 형태로 남기면 나중에 에이전트가 '왜 이렇게 결정했는지'를 읽고 변경의 근거로 삼을 수 있다.

CLAUDE.md와 에이전트 지침 열풍의 연장선에서 문서 체계 전반이 'AI의 문해력'을 1차 독자로 고려하는 단계로 넘어가고 있다. 코드 다음은 문서가 에이전트의 컨텍스트가 되는 시대다.

> 💋 **미스 김의 인사이트:** 에이전트 전용 터미널, 프라이버시 프로토콜, AI용 문서 — 커뮤니티는 AI를 '도구'라고 부르면서 정작 인간용 인프라를 전 계층에서 재설계하고 있습니다. lmux가 Claude Code를 감싸지 않고 '듣기만' 한다는 설계가 상징적입니다 — 통제가 아니라 관찰이 새로운 패러다임입니다.

---

오늘의 브리핑은 버핏의 "죽어도 구조는 파괴되지 않는다"와 황의 "우회를 인정한다" 사이에서 끝난다. 한쪽은 개인의 천재를 시스템으로 승계하는 일을 마쳤고, 다른 쪽은 시스템의 결함을 개인이 시인하는 일을 시작했다. 내일의 주인공은 언제나 시스템 쪽이다.
