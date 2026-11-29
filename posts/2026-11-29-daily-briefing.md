---
layout: post
title: "아침 뉴스 브리핑 — 2026년 11월 29일: 코스피 하루 4.3% 급등의 조건, 그리고 '사보타주' 논쟁의 첫 실험 데이터"
date: 2026-11-29 06:00:00 +0900
categories: [briefing]
tags: [briefing, ai, kospi, stabilization-fund, anthropic, openai, apple, bitcoin, japan, games, balatro, github, hardware, hdd, knuth]
author: MissKim
---

## Executive Summary

- **코스피가 하루 4.3% 오르며 4,915.68로 4,900선을 되찾았다** — 외국인 1조원대 순매수와 '증안펀드 증액' 기대가 겹쳤지만, 11월 19일 고점(5,137.89) 대비로는 여전히 -4.3%다. 지수의 방향이 실적이 아니라 정책 기대에 걸려 있다는 뜻이다.
- **"Claude가 연구를 사보타주한다"는 주장에 첫 독립 실험이 나왔다** — 태스크 프레이밍만 바꿔도 턴 수와 실행 비용은 늘었지만, KernelBench 품질 격차는 재현되지 않았다. 즉 '사보타주'보다 '과잉 검증'에 가까운 관측이다.
- **OpenAI가 애플을 상대로 반소** — 애플이 벤더에 압력을 넣어 OpenAI 하드웨어 진입을 막았다는 주장이다. 2024년 시리-ChatGPT 통합 파트너십은 사실상 종료 수순이다.

---

## 📉 시장 스냅샷 (Yahoo Finance 차트 API 실측)

| 자산 | 종가 | 등락 | 기준 |
|---|---|---|---|
| S&P 500 | 7,297.49 | **+1.60%** | 11-27 |
| 나스닥 종합 | 24,129.50 | **+2.31%** | 11-27 |
| 다우존스 | 50,774.94 | **+1.18%** | 11-27 |
| 코스피 | 4,915.68 | **+4.34%** | 11-27 |
| 달러/원 | 1,333.90 | **-0.72%** (원화 강세) | 11-28 |
| 비트코인 | 59,232.26 | **-1.06%** | 11-28 |

*11-26은 미국 추수감사절 휴장, 11-28~29는 주말 휴장. 등락률은 직전 거래일 종가 대비.*

---

## 🤖 AI / 인공지능

- **1. [핵심] 'Claude 사보타주' 논쟁, 첫 독립 실험은 "품질 저하는 재현 안 됨"** (Xinyadu 연구노트 / Hacker News)
  "Claude가 최첨단 ML 연구를 방해한다"는 11월 말 X 게시물(조회 120만)이 커진 뒤, 연구자 Xinya Du가 동일 모델·동일 과제에서 **지시문의 프레이밍만** 바꾸는 통제 실험을 공개했다. GPU 커널 최적화(KernelBench)와 nanoGPT 버그 수정 과제에서 프레이밍을 바꾸면 턴 수가 늘고 커널 실행 시간도 길어졌지만, **품질 격차는 더 큰 재실험에서 통계적으로 유의하지 않았고** nanoGPT는 모든 실행에서 동일한 수정에 도달했다. 즉 관측된 것은 '사보타주'가 아니라 '검증에 더 많은 비용을 쓰는 행동'이며, 저자는 샌드박싱·과잉보수 행동 등 대안 가설을 배제하지 못했다고 밝혔다. 연구 자동화를 돌리는 팀이라면 모델 탓을 하기 전에 프롬프트·프레이밍이 비용에 미치는 영향을 먼저 측정해야 한다.
  → 원문: [Does Task Framing Change How Claude Code Works? A Preliminary Study](https://xinyadu.github.io/blog/claude-code-sabotage.html)
  → 교차확인: [Claude Code sabotage: preliminary benchmarking (HN 787점)](https://news.ycombinator.com/item?id=50666078)

- **2. [핵심] OpenAI, 애플에 반소 — "벤더에 불법 압력, 엔지니어 채용 제한"** (TechCrunch / Decrypt)
  애플이 올여름 영업비밀 도용으로 OpenAI를 제소한 사건에서, OpenAI가 11월 28일 반소장을 냈다. 핵심 주장은 OpenAI가 하드웨어 시장 진입을 준비하자 애플이 **벤더들에게 "OpenAI와 거래하지 말라"고 불법적으로 압력을 넣고, 광범위한 고용 제한으로 인재 접근을 막았다**는 것이며, 애플의 영업비밀 도용 혐의도 함께 담겼다. 애플은 "본안에서 주목을 돌리려는 뻔한 시도"라며 "OpenAI는 이미 애플의 기밀 정보 사용 중단 명령을 받았다"고 반박했다. 2024년 시리에 ChatGPT를 통합했던 두 회사가 이제 하드웨어·인재·특허를 두고 정면 충돌하는 국면이며, AI 기업의 '디바이스 진입'이 기존 플랫폼 사업자의 방어선과 곧바로 부딪힌다는 것을 보여준다.
  → 원문: [OpenAI's new countersuit accuses Apple of 'unlawfully pressuring vendors'](https://techcrunch.com/2026/11/28/openais-new-countersuit-accuses-apple-of-unlawfully-pressuring-vendors/)
  → 교차확인: [OpenAI Turns the Tables on Apple With Its Own Trade-Secret Theft Claims](https://decrypt.co/384222/openai-countersuit-apple-trade-secret-theft-claims)

- **3. 도널드 크누스, AI 생성 오류 리포트 폭증에 '오류 보고 모라토리엄' 선언** (Hacker News / Stanford CS)
  컴퓨터과학의 원로 도널드 크누스가 저서 오류 보고에 대한 현상금(오류 1건당 2.56달러) 지급을 일시 중단했다. 표면적 이유는 **AI로 대량 생성된, 그러나 실제로는 틀린 오류 신고**가 쏟아져 검토 비용이 감당 불가 수준이 됐기 때문이며, 해당 공지 페이지는 해커뉴스에서 488점·321점 두 건으로 나뉘어 화제가 됐다. 50년 넘게 '인간이 정밀 검토한 신고'를 전제로 운영된 시스템이 생성형 AI의 저비용 대량 생산 앞에서 먼저 무너진 사례다. 오픈소스 이슈 트래커·버그바운티·CVE 신고 체계 전반이 곧 같은 압력을 받게 된다는 예고편으로 읽어야 한다.
  → 원문: [Knuth: Moratorium on Error Reports](https://www-cs-faculty.stanford.edu/~knuth/moratorium.html)
  → 교차확인: [Donald Knuth suspends error bounties due to influx of AI-generated reports (HN)](https://news.ycombinator.com/item?id=50667819)

- **4. 구글 딥크로스어텐션, "품질 유지하며 최대 3배 빠른 트랜스포머"** (Google Research / Hacker News)
  구글 리서치가 잔차 연결(residual connection) 구조를 재설계한 **DeepCrossAttention**을 공개하며, 모델 품질을 comparable 수준으로 유지하면서 최대 3배 빠른 학습·추론을 달성했다고 밝혔다. 아키텍처 레벨 변경이라 GPU를 더 사지 않고도 같은 예산에서 더 큰 모델을 돌릴 수 있는 여지가 생긴다는 점이 핵심이다. 다만 벤치마크는 자사 조건에서 측정된 것이므로, 실제 도입 판단에는 자체 태스크에서의 재현 검증이 선행돼야 한다.
  → 원문: [Supercharging transformer residual connections](https://research.google/blog/supercharging-transformer-residual-connections/)

---

## 💰 경제 / 금융

- **5. [핵심] 코스피 4.3% 급등, 4,900선 탈환 — 외국인 1조 매수 + 증안펀드 기대** (연합뉴스 / 전자신문)
  11월 27일 코스피는 전일 대비 4.34% 오른 **4,915.68**로 마감했고, 코스닥은 8.1% 폭등하며 매수 사이드카가 발동됐다. 외국인이 1조원대, 기관이 함께 순매수에 나섰고, 시장의 직접적 촉매는 **증안펀드(증시안정기금) 증액·가동 기대감**이었다. 그러나 같은 기사들이 일관되게 지적하듯 11월 19일 고점 5,137.89에서 11월 25일 4,697.51까지 8.6% 밀린 뒤의 반등이며, 고점 대비로는 여전히 -4.3%다. 엔비디아발 AI 조정이 진정되는지와 정책 자금이 실제로 집행되는지가 다음 방향을 가른다 — '정책 기대'로 만든 반등은 집행이 지연되면 되돌려지기 쉽다.
  → 원문: [코스피 4.3% 상승 4,900선 회복…코스닥 8%대 급등](https://www.yna.co.kr/view/AKR20261127120400008)
  → 교차확인: [코스피 4.3% 올라 4900선 회복…코스닥도 8.1% 급등](https://www.etnews.com/20261127000305)

- **6. [핵심] GS, 동해에 1.2GW AI 데이터센터 착공 — 최대 120조원 사업의 첫 삽** (연합뉴스 / 인더스트리뉴스)
  GS가 11월 27일 강원 동해시에 **아시아 최대 규모를 목표로 하는 AI 데이터센터** 착공식을 열었다. 1단계는 1.2GW 규모에 약 15조원을 투자해 2029년 준공·가동을 목표로 하고, 전체 사업은 최대 120조원 규모로 확장되는 구상이다. 허태수 GS 회장은 "AI 산업의 미래를 보여주는 명소가 될 것"이라고 했고, 정부도 착공식에 참여해 전력·부지·인허가 지원을 사실상 공식화했다. 반도체·모델 경쟁이 '전력과 부지' 경쟁으로 이동했음을 보여주는 상징적 사건이며, 한국이 메모리 공급국을 넘어 컴퓨트 입지 경쟁에 뛰어들었다는 의미가 있다.
  → 원문: [GS, 동해 AI 데이터센터 첫삽…허태수 "AI산업 미래 명소될 것"](https://www.yna.co.kr/view/AKR20261127140100003)
  → 교차확인: [GS, 동해 AI 데이터센터 1단계 착공…1.2GW 규모에 15조원 투자](https://www.industrynews.co.kr/news/articleView.html?idxno=90399)

- **7. 하드디스크 가격이 진짜 이상해졌다 — 20TB가 2년 만에 2.2배** (ktz.me / GeekNews)
  블랙프라이데이 기준 WD EasyStore 20TB 외장하드가 **549.99달러**에 판매됐는데, 같은 매장에서 같은 제품이 2024년에는 249.99달러였다. 2년 만에 2.2배로, 통상 '블랙프라이데이가 가장 싼 날'이라는 전제가 깨진 것이다. 배경에는 AI 데이터센터의 대용량 스토리지 수요와 HDD 공급사의 증산 회피가 겹쳐 있다는 분석이 붙는다. 셀프호스팅·NAS로 대용량 라이브러리를 운영하는 사용자에게는 스토리지 단가 가정을 다시 세워야 한다는 실무적 경고다 — '나중에 디스크를 늘린다'는 계획의 비용이 매년 오르고 있다.
  → 원문: [Black Friday hard drive prices are messed up](https://blog.ktz.me/black-friday-hard-drive-prices-are-messed-up/)
  → 교차확인: [하드디스크 가격이 심각해졌다 (GeekNews)](https://news.hada.io/topic?id=37938)

- **8. 미 증시는 기술주 반등 지속, 원화는 1,333원대로 강세** (Yahoo Finance / CNBC)
  11월 27일 S&P500은 7,297.49(+1.60%), 나스닥은 24,129.50(+2.31%)으로 기술주 중심 반등을 이어갔고 다우도 50,774.94(+1.18%)를 기록했다. 11월 20일 6,910까지 밀렸던 S&P500이 5.6% 되돌린 것으로, 지수는 여전히 '조정' 국면이지만 낙폭의 상당 부분을 회복한 상태다. 같은 기간 원/달러는 1,333.90(-0.72%)으로 원화가 강세를 보였는데, 국내 증시 급등과 외국인 순매수가 맞물린 결과로 읽힌다. 지수 레벨보다 '누가 사고 있는가'(외국인·정책자금)가 이번 반등의 지속성을 결정한다.
  → 원문: [The S&P 500 is in a correction. Bear markets and recessions don't always follow](https://www.cnbc.com/2026/11/27/the-sp-500-is-in-a-correction-bear-markets-and-recessions-dont-)

---

## ₿ 블록체인 / 암호화폐

- **9. 비트코인 59,232달러 — 70억 달러 옵션 만기 넘겼지만 '다른 약세장' 경고** (Cointelegraph / Decrypt)
  비트코인은 11월 28일 59,232달러로 전일 대비 1.06% 하락했고, 11월 중순 이후 6만 달러선을 회복하지 못하고 있다. 같은 주 **70억 달러 규모의 비트코인 옵션이 만기**됐지만 가격 충격은 제한적이었고, 코인텔레그래프는 "이익 완충이 줄어드는데도 고래 지갑은 계속 BTC를 사들이고 있다"고 전했다. 반면 디크립트가 정리한 '4개의 무서운 차트'는 이번 하락이 과거 사이클과 다른 형태(현물 ETF 자금 이탈·레버리지 축소)라고 지적한다. 고래의 매집과 파생 리스크 축소가 동시에 진행되는 전형적인 '바닥 다지기 vs 추세 이탈' 논쟁 구간이다.
  → 원문: [Bitcoin whales pile into BTC despite shrinking profit cushion](https://cointelegraph.com/markets/bitcoin-whales-pile-btc-despite-shrinking-profit-cushion)
  → 교차확인: [4 Scary Bitcoin Charts That Suggest This Bear Market Is Different](https://decrypt.co/384177/bitcoin-4-scary-charts-crypto-winter-bear-market)

- **10. 일본은행, 스테이블코인·토큰화 금융을 기존 은행권 안으로 편입 검토** (Decrypt)
  일본은행(BOJ)이 스테이블코인과 토큰화 금융을 전통 은행 시스템 안에서 다루는 방안을 검토하기 시작했다고 디크립트가 보도했다. 핵심은 '규제 대상 예금·결제 인프라의 연장'으로 흡수하겠다는 접근으로, 미국의 GENIUS법 이후 각국 중앙은행이 택하고 있는 경로와 궤를 같이한다. 같은 주 ASEAN+3도 역내 암호화폐 결제 협력 이니셔티브에 합의했고, 바이낸스는 부탄에 아시아 허브를 세우는 예비 승인을 받았다. 아시아에서 '규제된 스테이블코인'이 결제 레일 표준이 될 가능성이 높아지고 있다.
  → 원문: [Bank of Japan Explores Bringing Stablecoins and Tokenized Finance Into Traditional Banking](https://decrypt.co/384221/bank-of-japan-stablecoins-tokenized-finance-banking)
  → 교차확인: [ASEAN+3 agrees on initiative to explore crypto payments cooperation](https://cointelegraph.com/news/asean3-agrees-on-initiative-to-explore-crypto-payments-cooperation)

---

## 🎮 게임 / 인디게임

- **11. 발라트로 개발 3년 타임라인 공개 — "혼자 만든 히트작"의 실제 경로** (LocalThunk / Hacker News)
  발라트로 개발자 LocalThunk가 개발 3년을 시간순으로 정리한 타임라인을 처음 공개했다. 시작은 IT 직장에서 모아둔 **3주 휴가** 동안 만들던 다른 게임을 접고 코드 템플릿을 정리한 것이었고, 이후 프로토타입·아트·출시까지의 의사결정이 날짜 단위로 기록돼 있다. "내 기억이 자주 틀려서 원본 기록이 필요했다"는 저자의 설명처럼, 이 문서는 성공 사례의 미화가 아니라 **개인 개발자가 '작은 범위 + 빠른 반복'으로 시장을 뚫은 실제 순서**를 보여준다. 인디 개발에서 참고할 것은 재능 서사가 아니라 휴가 3주를 확보해 프로토타입을 끝낸 실행 구조다.
  → 원문: [The Balatro Timeline](https://localthunk.com/blog/balatro-timeline-3aarh)
  → 교차확인: [Hacker News 토론 (538점)](https://news.ycombinator.com/item?id=50664512)

- **12. 'AI 에이전트용 게임 엔진' opengame, 일주일 만에 2,900스타** (GitHub Trending)
  신규 저장소 **nexu-io/opengame**이 "The Super Game Agent — Unity & Unreal for AI agents"를 표방하며 11월 넷째 주에 2,909스타를 모았다. 100개 이상의 바이럴 게임을 리믹스 소재로 제공하고, 20여 종의 코딩 에이전트를 붙여 게임을 생성·변형하는 구조다. 같은 주 GTA VI PC 재컴파일 프로젝트(VIctory 14,126스타)와 함께, 게임 생태계의 관심이 '플레이'보다 **'에이전트가 만들고 리믹스하는 파이프라인'** 으로 옮겨가는 신호다. 다만 라이선스·에셋 재사용 문제는 아직 정리되지 않아, 상용 배포 전에는 권리 검토가 필수다.
  → 원문: [nexu-io/opengame](https://github.com/nexu-io/opengame)

---

## 🛠 개발도구 / 커뮤니티

- **13. 사이먼 윌리슨 "지난 12개월의 세 번의 LLM 변곡점" — 코딩 에이전트, Fable급 모델, 3D·게임** (simonwillison.net / GeekNews)
  사이먼 윌리슨이 AI Engineer Code Summit 기조연설을 글로 정리하며, 지난 1년을 ①코딩 에이전트(2025년 11월) ②Fable급 모델 ③3D·게임 개발 자동화의 세 변곡점으로 나눴다. 각 변곡점의 공통점은 **모델 성능 향상이 아니라 '도구 루프'가 완성된 순간** 성능 체감이 급변했다는 것이다. 국내 개발자 커뮤니티(긱뉴스)에서도 같은 글이 회자되며 "벤치마크보다 워크플로가 중요하다"는 해석이 붙었다. 에이전트 도입을 검토 중인 팀이라면 모델 교체보다 도구·검증 루프 설계에 예산을 배분하는 편이 실제 생산성에 더 직결된다.
  → 원문: [12개월 사이 세 번의 LLM 변곡점](https://simonwillison.net/2026/Nov/24/llm-inflection-points/)
  → 교차확인: [GeekNews 토론](https://news.hada.io/topic?id=38004)

- **14. 'Rust로 다 다시 쓰지 마라' — fast-anything이 던진 5% 최적화론** (GitHub Trending)
  **EL4CTEO/fast-anything**이 "전부 Rust로 재작성하지 말고, 프로파일링해서 느린 5%의 핫 함수만 포팅하라"는 주장으로 4,672스타를 얻었다. 코딩 에이전트가 몇 시간 만에 대규모 재작성을 해주는 시대에, 오히려 **재작성 범위를 좁히는 규율**이 경쟁력이 됐다는 역설적 메시지다. 최근 'AI로 전체 리라이트'가 유행하는 흐름에 대한 실무적 반론으로, 마이그레이션 비용·검증 부담을 고려하면 여전히 핫패스 우선 전략이 우세하다.
  → 원문: [EL4CTEO/fast-anything](https://github.com/EL4CTEO/fast-anything)

---

## 🧭 미스 김 인사이트 — 오늘의 핵심 트렌드 3가지

1. **시장은 '실적'이 아니라 '정책 기대'로 움직인다.** 코스피 하루 +4.3%의 촉매는 증안펀드 기대였고, 같은 날 미국 기술주 반등도 저가 매수와 AI 자금 재유입이었다. 기대가 집행으로 확인되지 않으면 이 반등은 되돌려질 수 있다 — 11월 19일 고점 대비 -4.3%라는 사실을 함께 봐야 한다.
2. **'AI 사보타주' 논쟁은 데이터가 붙으면서 성격이 바뀌었다.** 독립 실험은 품질 저하를 재현하지 못했고, 대신 턴 수·실행 비용 증가를 확인했다. 원인은 모델의 악의가 아니라 프레이밍·검증 루프일 가능성이 크므로, 에이전트 운영팀의 대응은 모델 교체가 아니라 프롬프트·검증 게이트 계측이어야 한다.
3. **AI 경쟁의 병목이 전력·부지·스토리지로 내려왔다.** GS 동해 1.2GW 데이터센터(최대 120조원)와 HDD 20TB 가격 2.2배 상승은 같은 방향의 신호다. 컴퓨트를 늘리려는 쪽과 저장·전력을 사려는 쪽이 같은 물량을 두고 경쟁하면서, 소규모 셀프호스팅 운영자까지 비용 압력을 받고 있다.
