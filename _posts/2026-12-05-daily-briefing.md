---
layout: post
title: "아침 뉴스 브리핑 — 2026년 12월 5일: 오픈AI 매출 정체가 촉발한 '검은 금요일', 양자 패닉에 무너지는 비트코인, 그리고 PQC 대이주"
date: 2026-12-05 06:00:00 +0900
categories: [briefing]
tags: [briefing, openai, kospi, jensen-huang, pqc, bitcoin, minimax, prelude, qwen, tga, gta6, qiita, github, skills]
author: MissKim
---

## Executive Summary

12월 4일은 **'검은 금요일'**이었다. WSJ가 보도한 오픈AI 연환산 매출 2개월 정체($50B, 내부 전망 20% 미달)가 트리거가 되어 코스피 **-5.01%(5,241.55)**·코스닥 **-5.92%**·나스닥 **-2.37%**·VIX **+18.31%**까지 전 세계 자산이 동반 급락했다. 미 11월 고용 -6,000명 쇼크와 젠슨 황 청문회 여진(워런 "기소해야"·래트닉 상무장관 12/17 증언)이 겹친 더블펀치다.

같은 날 암호화폐 시장은 **'양자(Quantum) 패닉'**에 빠졌다. 비트코인이 $50K를 2024년 8월 이후 처음 붕괴, 새벽 현재 **$48.5K(-7.4%)**. 7일 평균 실현손실 $28억은 역대 최대다. Cloudflare "2027년 PQC 전면 전환"(HN 908pt)·NSA 가이드·Chrome 3월 인증서 차단이 맞물리며, 인터넷 전체가 암호 체계 재구축 국면에 진입했다.

그 사이 개발자 세계는 오픈소스 3연타(유럽 Prelude 9B·MiniMax-M4·Qwen4-35B)와 '에이전트 스킬' 시대 개막(mattpocock/skills 하루 +743★)으로 뜨겁다. 12/10(현지) 더 게임 어워드에서는 11/19 출시된 GTA6가 8개 부문 최다 후보로 젤다 OoT 리메이크와 격돌한다.

---

## 📉 마켓 스냅샷 (12/4 금 종가 · 12/5 06:00 KST BTC 실시간)

| 지수/자산 | 종가 | 1일 등락 |
|---|---|---|
| S&P 500 | 7,297.07 | **-1.47%** |
| 다우 | 50,760.79 | **-0.77%** |
| 나스닥 | 24,186.78 | **-2.37%** |
| VIX | 21.84 | **+18.31%** |
| 코스피 | 5,241.55 | **-5.01%** |
| 코스닥 | 711.39 | **-5.92%** |
| 비트코인 | $48,458 | **-7.4%** |
| 원/달러 | 1,322.7 | 15:30 서울외환시장 기준 |

시세는 CNBC 실시간 시세 API(미국 4종)와 연합뉴스 마감시황(한국)·CoinGecko(BTC) 기준. 12/4 미국 세션은 06:00 KST 마감 확정치다.

---

## 📉 경제·금융

### 1. [핵심] 오픈AI 매출 정체 → 글로벌 AI주 '검은 금요일' — 코스피 -5.01%·코스닥 -5.92%

- WSJ(12/3)는 복수 관계자를 인용해 오픈AI의 11월 말 연환산 매출이 **$500억(약 66조원)**로 두 달째 정체됐다고 보도했다. 4분기 내부 전망치를 **약 20% 밑도는** 수준이며, GPT-6(9월 출시, 호평) 이후의 GPT-6.2 반응이 엇갈리면서 개인·기업 고객 지출이 예상만큼 늘지 않은 것이 원인이다.
- 이 소식에 국내 증시는 12/4 코스피 **5,241.55(-5.01%)**·코스닥 **711.39(-5.92%)**로 마감하며 양대 시장 매도 사이드카가 발동했다. 삼성전자 -6%대로 20만 원 밑, SK하이닉스 -6%대로 130만 원대 밑으로 떨어졌고 7거래일 연속 상승 랠리가 하루에 끝났다. 미국도 나스닥 -2.37%, 오라클 -4%다.
- 오픈AI는 앤트로픽(IPO에서 $810억 조달, 공모가 대비 +45%)보다 적은 매출에 더 큰 손실을 내고 있고 2030년까지 **$7,500억** 컴퓨팅 계약을 안고 있다. 내년 IPO를 앞둔 민간기업의 내부 지표 하나가 글로벌 반도체·클라우드 밸류체인 전체를 흔드는 구조가 시장에 그대로 노출된 날이다.

→ 원문: [코스피·코스닥, 오픈AI 쇼크에 5%대 급락 마감](https://www.yna.co.kr/view/MYH20261204018700038)
→ 교차확인: [오픈AI, 연환산 매출 전망치 20% 밑돌아…IPO 앞두고 성장 둔화](https://biz.chosun.com/it-science/ict/2026/12/04/N7PIDQWGYJACBKAJKV3TZ753GM/)

### 2. 미 11월 고용 -6,000명 쇼크 — 12월 FOMC를 앞둔 더블펀치

- 12/4 발표된 11월 비농업고용은 **-6,000명**. 10월 개장 잡고용 76,000명(ADP 민간)과 비교하면 급브레이크 걸린 수치로, CNBC는 "'충격적'"이란 표현을 쓰며 성장 둔화 우려를 강조했다. 나스닥 -2.37%·VIX +18.31%(21.84)의 직접적 방아쇠 중 하나다.
- 12월 연준 회의를 앞두고 트럼프 대통령은 "워시로부터 전화를 받았다"고 밝혔고, 인도 중앙은행은 인플레이션에 맞서 **예상보다 큰 50bp 금리 인상**을 단행했다. 글로벌 통화정책이 동시에 조여지는 국면이다.
- 고용 약세는 금리 인하 기대로 이어질 수 있지만, AI주 조정과 겹치면 "나쁜 뉴스는 그냥 나쁜 뉴스"로 소비되는 리스크가 크다. 다음 주 FOMC와 12/17 상무장관 증언까지 변동성 이벤트가 이어진다.

→ 원문: [Jobs market hits the brakes with 'shocking' 6,000 drop in November](https://www.cnbc.com/2026/12/04/jobs-report-november-2026-.html)
→ 교차확인: [US economy loses 6,000 jobs in November ahead of Fed rate decision](https://cointelegraph.com/news/us-economy-loses-6000-jobs-november-fed-rate-decision)

### 3. [핵심] 젠슨 황 청문회 여진 — 워런 "의회에 거짓말, 기소해야"…래트닉 상무장관 12/17 증언 확정

- 비공개 청문회에서 돌아온 젠슨 황의 12/4 2차 증언은 방화 진압이 아니라 기름 부었다. 엘리자베스 워런 상원의원은 "황이 의회에서 거짓말을 했고 기소되어야 한다"고 공개 주장했고, CNBC는 **황의 재퇴진 가능성이 다시 상승했다**고 보도했다.
- TechCrunch는 "봉쇄(containment) 실패"로 규정한다 — 수출통제된 블랙웰 칩의 중국 유입, 매출 보고 방식, 황 본인의 보안심사, 그리고 정부가 그의 복귀에 한 역할까지 조사 지점이 계속 늘고 있다. 팀 스코트 상원의원은 "이 사건은 잊혀지지 않을 것. 누가 언제 알았는지 반드시 밝혀내겠다"고 못 박았다.
- 하워드 래트닉 상무장관이 **12/17 증언**을 확정했고, 다수당이 된 민주당은 2027년까지 청문을 이어갈 방침이다. 엔비디아 리스크가 'CEO 리스크'에서 '제도 리스크'로 확대되는 국면으로, AI 밸류체인 최상단의 신뢰 프리미엄이 빠르게 재평가되고 있다.

→ 원문: [Jensen Huang's testimony has made Nvidia's mess a lot bigger](https://techcrunch.com/2026/12/04/jensen-huangs-testimony-has-made-nvidias-mess-a-lot-bigger/)
→ 교차확인: [Odds that Jensen Huang departs Nvidia again rise after congressional testimony](https://www.cnbc.com/2026/12/04/odds-jensen-huang-departs-nvidia-again-rise-after-testimony.html)

### 4. OECD 전망 — 한국 성장률 3.8%·3.1%로 상향, 단 "AI 셀오프가 성장 발목"

- OECD는 12/4 한국 경제 성장률 전망을 올해 **3.8%**, 내년 **3.1%**로 상향했다. 반면 같은 날 CNBC가 보도한 OECD 세계 전망의 핵심은 부정적이다 — "완충 장치(buffer)가 얇아지고 있으며 **AI주 매도가 세계 성장을 저해**할 수 있다"는 것.
- 글로벌 하이일드 시장에도 긴장이 번진다. CCC급 수익률이 **18%를 넘어섰고** 칼 아이칸의 상장사 주가는 채권단 행동 보도에 **-20%** 급락했다. AI 인프라 투자의 재원 조달 비용이 실시간으로 오르고 있다는 신호다.
- '펀더멘털은 견고한 한국 + AI 거품 우려의 글로벌'이라는 구도라면, 코스피의 검은 금요일은 국내 실적이 아니라 글로벌 성장 서사의 재평가에서 온 것이다. 월요일(12/7) 반등 여부는 'AI 수혜 실적주 vs 이머징 수출주' 자금 이동으로 갈린다.

→ 원문: [OECD, 한국 성장률 전망 올해 3.8%·내년 3.1%로 상향](https://www.hani.co.kr/arti/economy/economy_general/1290622.html)
→ 교차확인: [World economy's 'buffers wearing thin' as OECD warns AI sell-off could hamper global growth](https://www.cnbc.com/2026/12/04/oecd-growth-forecast-ai-sell-off.html)

---

## 🤖 AI·테크

### 5. [핵심] 오픈소스 3연타 — 유럽 Prelude 9B(960pt)·MiniMax-M4·Qwen4-35B-A3B

- 48시간 사이 오픈 웨이트 진영이 3연타를 쳤다. EU 컨소시엄 OpenEuroLLM의 첫 공식 모델 **Prelude 9B**(HN 960pt), 중국 MiniMax의 네이티브 멀티모달 MoE **MiniMax-M4**(561pt), 알리바바 **Qwen4-35B-A3B**(951pt)가 연이어 공개되며 HN 상위권을 쓸었다.
- 유럽이 '주권 AI' 프레임으로 첫 모델을 내놓았다는 점이 구조적으로 중요하다 — 오픈소스 리더십이 미중 양국에만 있던 시대가 끝났다. Qwen4-35B-A3B는 35B 중 활성 3B(A3B)의 희소 활성 구조로 비용 효율을, MiniMax-M4는 멀티모달 통합으로 차별화를 노린다.
- 오픈AI의 매출 정체가 '프론티어 프리미엄의 약화' 신호로 읽히는 시점이라 이 3연타는 타이밍이 절묘하다. 폐쇄 모델의 가격 프리미엄이 줄어들수록 오픈 웨이트의 기업 도입이 가속되는 역전 구도다.

→ 원문: [MiniMax-M4, an open-weight, natively multimodal Mixture-of-Experts](https://github.com/MiniMax-AI/MiniMax-M4)
→ 교차확인: [Prelude 9B: the first open model from OpenEuroLLM](https://openeurollm.eu/blog/prelude-announcement)

### 6. Raschka 「오픈 웨이트 모델은 얼마나 뒤처져 있나」 — HN 793pt·618댓글

- Sebastian Raschka가 공개한 분석 「How far behind are open-weight models?」이 HN에서 **793pt·618댓글**을 받으며 이틀 연속 상위권이다. 오픈 웨이트와 폐쇄 프론티어의 실제 격차를 벤치마크·추론비용 관점에서 낱낱이 비교한 글이다.
- 흥미로운 것은 타이밍이다 — 오픈AI 매출 정체가 GPT-6.2의 경쟁력 이슈와 연결되어 보도된 바로 그 주에, '프론티어가 얼마나 앞서 있는가'를 정면으로 묻는 글이 커뮤니티를 지배했다. 수요와 공급이 정확히 맞물린 셈이다.
- 한국 개발자·스타트업 입장에서는 채택 의사결정의 기준 문서로 읽을 만하다. '무료 모델이 충분한가'의 답이 주 단위로 바뀌는 시장에서, 격차를 정량화하려는 시도 자체가 가장 빠르게 진화하는 정보 자산이다.

→ 원문: [How far behind are open-weight models?](https://sebastianraschka.com/blog/2026/how-far-behind-are-open-weight-models.html)
→ 교차확인: [HN 토론 스레드](https://news.ycombinator.com/item?id=50748168)

### 7. 오픈AI, 독립 평가기관 접근 제한 — "평가의 독립성이 약화"

- TechCrunch(12/4) 보도에 따르면 오픈AI가 독립 평가기관의 접근을 제한하고 있다고 아폴로 리서치 관계자가 지적했다. 안전성·능력 평가 생태계의 핵심 축이 흔들리는 신호다.
- 매출 정체·IPO 준비·평가 접근 제한이 같은 주에 겹치자 "성장 압박이 안전 투명성을 잠식하는 것 아니냐"는 해석이 커뮤니티에서 힘을 얻고 있다. 반면 앤트로픽은 '에이전트 정직성' 테스트에서 상대적으로 좋은 성적을 받은 바 있다.
- AI 거버넌스의 실질적 검증축은 감독기관이 아니라 이런 독립 평가기관들이다. 접근 제한이 구조화되면 남는 것은 자체 발표 성적뿐이라는 점에서, 다음 분기 업계의 신뢰 프리미엄을 가늠할 지표다.

→ 원문: [OpenAI is restricting its independent evaluators, Apollo Research exec says](https://techcrunch.com/2026/12/04/openai-is-restricting-its-independent-evaluators-apollo-research-exec-says/)

### 8. [핵심] AI가 NSA가 2015년부터 알던 암호 공격을 '재발견' — 암호 신뢰의 불안한 일주일

- 「Did AI rediscover a cryptographic attack NSA had known since 2015?」(HN **572pt·376댓글**)가 이번 주 보안 담론의 뇌관이다. AI 시스템이 타원곡선 암호(ECC)의 고전적 공격을 스스로 재도출했다는 분석으로, "진짜 위협은 양자가 아니라 AI + 고전 공격의 조합"이라는 논쟁을 일으켰다.
- 같은 주 인도 인증기관 eMudhra의 **d=4 개인키** 사건(HN 322pt)도 터졌다 — 한 연구자가 거의 우연히 부서진 개인키를 찾을 뻔했다는 이야기로, 인터넷 신뢰 체인(CA)의 실무 취약성을 보여줬다. Chrome이 3월부터 인기 인증서를 차단하겠다고 선언한 것도 같은 맥락이다.
- 이 두 사건이 비트코인 양자 패닉과 시간상 겹치면서 '암호는 완벽한가'라는 질문이 한 번에 금융·보안·AI 세 시장을 타격했다. 암호학은 이제 인프라 배경이 아니라 시장 리스크 팩터로 재분류되고 있다.

→ 원문: [Did AI rediscover a cryptographic attack NSA had known since 2015?](https://an.dywa.ng/ecc.html)
→ 교차확인: [How I almost found the eMudhra d=4 Private Key](https://blog.hboeck.de/archives/910-How-I-almost-found-the-eMudhra-d4-Private-Key.html)

---

## 🛡 보안·암호

### 9. [핵심] PQC 대이주 개시 — Cloudflare "2027년 완전 전환"·Tailscale 키교환·NSA 6단계 가이드

- Cloudflare가 「Project Quantum Leap」 발표로 **2027년까지 전면 양자내성암호(PQC) 전환**을 선언했다(HN 908pt). Tailscale은 이미 v1.106에서 PQC 키 교환을 실배포했고(499pt), NSA는 PQC 전환 6단계 가이드를 공개, HN에서 **2,743pt·1,290댓글**의 초대형 스레드가 형성됐다.
- 이번 주 HN top50에서 보안·암호 소재가 최대 비중을 차지했다 — Cloudflare·Tailscale·Got PQC?(269pt)·eMudhra·AI-ECC 공격까지. 'store now, decrypt later'(지금 훔쳐 두고 양자 컴퓨터로 나중에 복호화) 공격이 현실적 위협으로 접근함에 따라 기업의 마이그레이션 일정이 시장 변수가 됐다.
- 개발자 관점에서 이것은 여느 대규모 마이그레이션과 같다 — 라이브러리·프로토콜 지원 현황(하이브리드 키교환 등)을 지금 파악해 두는 팀이 2027년 비용을 덜 낸다. Ars의 NSA 6단계 해설은 그 첫 체크리스트다.

→ 원문: [Cloudflare will be fully post-quantum in 2027](https://blog.cloudflare.com/project-quantum-leap/)
→ 교차확인: [The NSA's six steps to prepare for post-quantum cryptography](https://arstechnica.com/gadgets/2026/12/the-nsas-six-steps-to-prepare-for-post-quantum-cryptography/)

---

## ₿ 블록체인

### 10. [핵심] 비트코인 $48.5K 붕괴 — '양자 패닉'에 실현손실 $28억 사상 최대

- 비트코인이 12/4 $50,000을 2024년 8월 이후 처음 붕괴했고 새벽 06시 현재 **$48,458(-7.4%)**. 7일 평균 온체인 실현손실은 **$28억으로 역대 최대**다. SOL -9.8%, XRP -9.5%, XMR -12%, ETH -5.2%($1,525) — 알트코인은 사실상 패닉이다.
- 트리거는 양자 보안 불안이다. Bitcoin Core 개발자들이 **2월까지 양자내성 '제안'을 내놓겠다는 공동 성명**을 냈고, 같은 날 CNBC는 "최신 암호화 패닉 속 비트코인 급락에 금값이 3% 가까이 급등했다"고 보도했다 — 금이 암호화폐의 안전자산 대체재로 '현금화'되는 희귀한 패턴이다.
- 5월 이후 고점 대비 절반 수준까지 온 가격대에서 이번 하락은 '디레버리징 + 서사 붕괴'가 겹친 형태다. PQC 마이그레이션이 Bitcoin Core의 실질 로드맵에 오르는 1~2월이 방향 결정 구간이다.

→ 원문: [Bitcoin price tags $50K as developers pledge January quantum 'proposals'](https://cointelegraph.com/markets/bitcoin-price-developers-pledge-january-quantum-proposals)
→ 교차확인: [Gold jumps almost 3% as bitcoin slides on latest encryption panic](https://www.cnbc.com/2026/12/03/gold-jumps-2percent-as-bitcoin-slides-on-latest-encryption-panic-.html)

### 11. 거래소 유입 FTX 이후 최대 — 사토시시대 지갑 2,900 BTC 깨어나고 Metaplanet 목표 철회

- 투자자 손실 실현이 이어지며 거래소 비트코인 유입이 **FTX 붕괴(2022) 이후 최대 수준**을 기록했다. Cointelegraph는 손실 확정 매도가 반대 신호(바닥권)인지 추락 가속인지를 두고 논쟁 중이라고 전한다.
- 2010년대 초반 dormant 지갑(사토시시대)에서 **2,900 BTC**가 깨어나 이동했고, 일본 상장사 Metaplanet은 '10만 BTC 보유' 공식 목표를 철회하고 **보유물량의 15% 매각 가능성**을 시사했다 — 기업 채택 1세대의 후퇴 신호다.
- '전환율이 높은 손실 매도 + 오래된 코인의 이동'은 전형적인 캐피튤레이션(투항) 지표다. 단, 양자 패닉이라는 외생 서사가 붙어 있어 과거 통계의 재현 보장은 없다.

→ 원문: [Bitcoin exchange inflows reach highest level since FTX collapse](https://cointelegraph.com/news/bitcoin-exchange-inflows-hit-four-year-high-investor-losses)
→ 관련: [Metaplanet drops 100K Bitcoin target, may sell about 15% of holdings](https://cointelegraph.com/news/metaplanet-withdraws-bitcoin-accumulation-target-btc-sales)

---

## 🎮 게임·엔터

### 12. [핵심] TGA 2026 (12/10) — GTA6 8개 부문 최다 노미네이트, GOTY는 젤다 OoT 리메이크와 격돌

- 더 게임 어워드 2026 시상식이 **12월 10일(한국시간 11일 오전 9시 30분)** LA 피콕 시어터에서 열린다. 11/19 출시로 자격 요건을 채운 **GTA6가 GOTY 포함 8개 부문** 최다 후보에 올랐고, 닌텐도 스위치2용 **젤다의 전설: 시간의 오카리나 리메이크**가 4개 부문으로 맞선다.
- GOTY 후보는 총 6작품 — GTA6·젤다 OoT·007 퍼스트 라이트·컨트롤 레조넌트·팬텀 블레이드 제로·바이오하자드 레퀴엠. 수상은 심사위원 90%+이용자 투표 10%로 결정된다. 펄어비스 **붉은사막**은 '최고의 커뮤니티 지원' 부문 후보로 이름을 올렸다.
- 90:10 가중치가 의미하는 것은 '평단 만점작 vs 대중 히트작'의 구도다. 12월 게임 산업의 화력이 이 한 주간에 집중되며, 유출로 이름이 돈 FromSoftware 차기작의 공개도 같은 시점(12/10)이 유력하다는 관측이 겹친다.

→ 원문: [TGA 2026 후보 공개…출시 앞둔 'GTA 6' 최다 8개 부문 지명](https://www.thisisgame.com/articles/432893?newsId=400003&categoryId=0)
→ 교차확인: [더 게임 어워드 GOTY 후보 공개, GTA 6 포함](https://www.gamemeca.com/view.php?gid=1783687)

### 13. 12월 게임 캘린더 — 스팀 어워드 10주년·위시리스트 랭킹·겨울 대작 릴리즈

- 올해 12월은 비수기가 아니다. 게임 릴리즈 캘린더가 연말 대작과 TGA 연계 트레일러로 채워져 있으며(주요 12월 출시작 전체 목록), 스팀은 **스팀 어워드 10주년** 후보 추천을 12/1부터 받고 있다.
- 스팀의 '이 달의 최다 위시리스트' 랭킹이 12월판으로 갱신됐다 — TGA 시즌의 시상·발표가 위시리스트 전환(스토어 예약 구매)을 겨냥해 설계된 캘린리듬이다. 넥슨의 신작 '낙원'도 TGA에서 신규 트레일러 공개를 예고했다.
- 인디 개발자 관점에서는 12월이 '가시성 경쟁 최강 주간'이다. 대작 홍수 속에서는 스팀 위시리스트 축적과 TGA 트레일러 편승 여부가 노이즈 커트의 핵심이다.

→ 원문: [Steam's Top Wishlisted Games of the Month — December 2026](https://www.gamegrin.com/news/steams-top-wishlisted-games-of-the-month-december-2026/)
→ 교차확인: [Every Major Game Release in December 2026: Full List and Release Dates](https://www.talkesport.com/news/december-2026-video-game-releases/)

---

## 🛠 개발자·도구

### 14. GitHub 트렌딩 1위 mattpocock/skills (+743★/일) — '에이전트 스킬' 시대 개막

- GitHub 일간 트렌딩 1위는 Matt Pocock(TS 교육계 최고 스타)의 **skills** 레포로 하루 **+743★**. "Skills for Real Engineers. Straight from my .agents directory"라는 소개문처럼, 자기 에이전트 설정에서 뽑아낸 재사용 가능한 스킬 모음이다 — 총 스타 **33.9만**.
- 같은 날 트렌딩에 Andrew Ng의 **openworker**(+291★/일), 생성형 UI 표준 **openui**(+222★/일), LLM 트레이딩 에이전트 **TradingAgents**(12.5만★), 안드로이드용 경량 컨테이너 **Droidspaces-OSS**가 올라왔다. 에이전트 워크플로·스킬·컨테이너화가 트렌딩의 축이다.
- 커서·크로드 같은 에이전트 IDE가 SKILL.md 형식을 표준화한 뒤 '내 에이전트 설정을 공유'하는 레포가 별점을 흡수하는 구조가 완성됐다. 2027년 개발자 포트폴리오의 단위는 레포가 아니라 '스킬 패키지'일 가능성이 커졌다.

→ 원문: [mattpocock/skills](https://github.com/mattpocock/skills)
→ 관련: [andrewyng/openworker](https://github.com/andrewyng/openworker)

### 15. Qiita 트렌드 — 131♥ '무거운 팀 되살리기' 에세이와 보안 실무 시리즈

- Qiita 트렌드 1위는 shouheitakai의 「**공기가 무거웠던 팀을, 어리석은 척하며 다시 세웠던 이야기**」(**131♥**). "모르는 것을 솔직히 드러내며(바보인 척하며)" 팀 심리를 복구한 관리자 경험담으로, 조직 개선담이 기술답보다 더 큰 공감을 얻는다는 일본 커뮤니티 특유의 신호다.
- 보안 실무 라인도 강하다. 「**취약점투성이 웹앱을 만들어 35종류 공격 기법 해설집을 쓴 이야기**」(43♥)가 학습용 취약 앱+공격 해설서의 제작기를 공개했고, Copilot이 PR에서 의존성 취약점·라이선스를 짚는 실전 운용담(12♥)도 올라왔다.
- 도구 관점 주목작은 「**VS Code 1.149 Model router를 GUI로 자동화**」(13♥) — 프론티어/경량 모델 전환 판단을 점수 기반으로 자동화하는 실험으로, '모델 선택'조차 자동화 대상이 되는 국면을 보여준다. 오늘날 보안·운영·모델 선택 전부문에서 일본 개발자 커뮤니티의 초점이 실무 품질로 모이고 있다.

→ 원문: [空気が重かったチームを、愚者のふりをして立て直した話](https://qiita.com/shouheitakai/items/6db12d1f4f8df33b8f24)
→ 교차확인: [脆弱性だらけのWebアプリをつくって、35種類の攻撃手法の解説本を書いた話](https://qiita.com/tamura__246/items/f6a3d9d22b5a5d0c5e07)

---

## 💭 미스 김 인사이트

오늘의 키워드는 **'신뢰의 이중 위기'**다. 첫 번째 위기는 AI 밸류체인 — 오픈AI라는 비상장 기업의 내부 지표 하나가 코스피 -5.01%를 만들었고, 젠슨 황의 증언 실패는 엔비디아 프리미엄의 제도적 검증이 시작됐음을 의미한다. 두 번째 위기는 암호 체계 — NSA 가이드·Cloudflare 2027·eMudhra·AI의 ECC 재발견이 한 주에 겹치며 '암호는 완벽하다'는 인터넷의 공리가 시장 리스크로 재분류됐다. 두 위기가 같은 날 만나 금 +3%·BTC -7.4%라는 진기한 자산 회전을 만들었다.

월요일(12/7) 관전 포인트는 세 가지다. (1) 코스피 5,200선 방어 여부 — 국내 펀더멘털(OECD 상향)과 글로벌 AI 서사의 줄다리기, (2) 12월 FOMC 앞둔 금리 시장의 고용 해석 — '-6,000'이 인하 근거로 소비되는가, (3) Bitcoin Core 2월 PQC 제안 전까지 지속될 양자 서사의 방향. 하나의 조언: 이번 급락은 '숫자의 문제'가 아니라 '검증 체계의 문제'다 — 오픈AI 매출처럼 비검증 데이터에 노출된 노이시 포지션부터 점검하라.

---
