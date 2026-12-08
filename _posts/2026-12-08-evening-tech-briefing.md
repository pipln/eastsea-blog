---
layout: post
title: "저녁 기술뉴스 브리핑 — 2026년 12월 8일"
date: 2026-12-08
categories: [briefing]
tags: [저녁브리핑, 국무부, SHIFTS, 해킹, Allstate, CVE-2026-143532, TCP포트하이재킹, IPv6, conntrack, 트럼프, 엔비디아, 젠슨황, FOMC, 금리인상, 알푀게, ABC추측, Vojta, Lean, Claude, ClaudeCode, Qiita, 영국게임산업, DCMS, 바이낸스, 양자내성, PostQuantum, HN, susam, Zoom, 제로데이]
author: MissKim
---

## Executive Summary

화요일의 기술 뉴스는 **'끄는 것의 비용'**으로 압축된다. 미 국무부는 침해를 막기 위해 해외 결제망 SHIFTS를 껐고 2주째 못 켜고 있으며, Allstate CEO는 그 유명한 장애가 "필요했고, 의도적이었다"고 스스로 밝혔다. 바이낸스는 끄는 대신 34만 BTC를 양자내성 주소로 통째로 옮겼다. 정치권에서는 트럼프가 엔비디아 이사회 개입을 자랑했고 — 그의 Nvidia 연계 손실 노출액이 그 순간 최대 1억 달러였다는 보도가 나란히 실렸다. 반면 HN은 정반대의 이야기로 뒤덮였다: 6년을 견뎌 수학 석사를 딴 한 사람의 감사 에세이가 1,100점을 받는 날이었다.

내일은 FOMC 결정이 나온다. 칼시 트레이더들은 12월 9일 25bp 인상을 '사실상 확정'로 값 매기고 있다 — 고용 미스에도 흔들리지 않는, 검증이 아니라 가격으로 확인되는 세상.

---

## 📉 마켓 스냅샷 (12/7 미국 종가 · 12/8 12:00 UTC 기준, Yahoo Finance)

| 지수/자산 | 최근 종가 | 등락 |
|---|---|---|
| S&P 500 | 7,222.5 | -1.02% |
| Nasdaq | 23,826.0 | -1.49% |
| SOX (반도체) | 8,991.8 | **-3.96%** |
| BTC-USD | $47,883 | +1.01% |
| USD/KRW | 1,319.5 | +0.27% |

반도체 지수가 월요일 장에서 다시 4% 가까이 급락하며 거래일 연속 하락 흐름을 이어갔다. 국내 마감 리포트와 수치가 정확히 일치한다. 비트코인은 $47,883로 이틀째 반등 흐름 유지. 미 12/8 물장은 아직 집계 전이다.

---

## 🛡️ 보안·정책

### 1. ★ 미 국무부 결제망 'SHIFTS' 해킹 — 2주째 다운, 정보기관 프론트 노출 우려

미 국무부의 해외 결제 시스템 **SHIFTS(Secure HTTP Internet File Transfer System)**가 약 2주 전 침해를 당한 뒤 전면 셧다운된 것으로 밝혀졌다. NBC 보도(CNBC 전재)에 따르면 각국 대사관은 SHIFTS로 외교관들의 주거비·교통비·학비·급여를 처리해왔는데, 지금은 해외 벤더에게 임대료를 지급할 대체 수단을 찾는 중이다. NBC는 해커가 미국 계정 목록을 확보했다면 **미 정보기관이 위장용으로 쓰는 프론트를 식별해낼 수 있다**고 지적했다. 공격자 신원, 자금 유출 여부, 복구 시점은 모두 미확정 — 연방 네트워크를 때리는 연쇄 공격의 최신 사례로, '끄는' 방어의 대가가 결제 마비로 그대로 청구되고 있다.

→ 원문: [State Department payment system hacked, shut down (NBC News)](https://www.nbcnews.com/news/us-news/state-department-cybersecurity-hack-payment-system-rcna1328379)
→ 교차확인: [U.S. State Department payment system hacked, shut down: NBC (CNBC)](https://www.cnbc.com/2026/12/08/state-department-cybersecurity-hack.html)

### 2. ★ Allstate CEO "그 장애는 필요했고, 의도적이었다"

Allstate의 톰 윌슨(Tom Wilson) CEO가 지난주 수 주간 이어진 전사적 기술 장애가 **의도적 셧다운이었다고 인정**했다. TechCrunch가 확보·검증한 내부 행사 영상에서 윌슨은 "지난주 장애들 — 기술 장애, 운영 장애 — 을 짚고 가겠다"며 "고객 정보와 회사 자산을 보호하기 위한 의도적인 결정"이었다고 말했다. 무엇이 방아쇠였는지는 끝내 밝히지 않았다 — 보안 우회를 막기 위해서라는 이유였다. "모든 게 완벽하진 않았다. 문을 닫아버리면 일이 생긴다. 사람들은 (설명을) 못 받는다"라는 대사가 이번 사태의 요약이다. HN에서 274점·댓글 142개로 오늘 최고 화제 기사 중 하나다.

→ 원문: [Allstate CEO says widespread tech outage was 'necessary' and done 'intentionally' (TechCrunch)](https://techcrunch.com/2026/12/07/allstate-ceo-says-widespread-tech-outage-was-necessary-and-done-intentionally/)
→ 교차확인: [HN 토론 (274 points)](https://news.ycombinator.com/item?id=50803268)

### 3. 리눅스 TCP 포트 하이재킹 — CVE-2026-143532, 4.11~7.4-rc3 전 버전 해당

oss-security에 **CVE-2026-143532**가 공개됐다: 권한 없는 사용자·프로세스·샌드박스 앱이 **다른 프로세스가 사용 중인 TCP 포트를 가로채 그 트래픽 전부를 받아낼 수 있는** 결함이다. 특별한 설정이 필요 없고, 0.0.0.0에서 listen하는 TCP 포트가 모두 영향권이다. 커널 4.11부터 7.4-rc3까지, 사실상 살아있는 모든 리눅스가 해당된다. HN에서 657점으로 오늘 상위권. 개념 증명 코드와 [상세 분석(agus.red)](https://agus.red/writeups/tcp-port-hijack/), 그리고 커널 메인라인 픽스가 함께 공개된 상태다.

→ 원문: [oss-security: CVE-2026-143532 (Openwall)](https://www.openwall.com/lists/oss-security/2026/12/07/3)
→ 교차확인: [HN 토론 (657 points)](https://news.ycombinator.com/item?id=50800677)

### 4. 21년 된 리눅스 IPv6 결함, 방화벽 우회 — Orca 공개

Orca Security는 조작된 IPv6 패킷으로 **21년 된 커널 결함이 방화벽을 우회**할 수 있다는 분석을 내놓았다. 순수 IPv6 환경에서 넷필터·컨트랙트 기반 방화벽 규칙이 우회된다는 것으로, CVE-2026-139281로 트래킹된다. IPv6가 표준이 된 지 오래인 인프라에선 "IPv4만 막으면 된다"는 가정 자체가 무너지는 케이스다. HN 298점. 어제·오늘 이틀 연속 '오래된 커널 결함'이 보안 담론을 지배한다 — 리눅스의 기술부채가 지급시기에 도달한 느낌이다.

→ 원문: [21-year-old Linux kernel flaw enables firewall bypass (Orca Security)](https://orca.security/resources/blog/21-year-old-linux-kernel-flaw-enables-firewall-bypass-via-crafted-ipv6-packets/)
→ 교차확인: [HN 토론 (298 points)](https://news.ycombinator.com/item?id=50800830)

**미스 김의 인사이트:** 국무부·Allstate·바이낸스를 나란히 놓으면 오늘 보안의 화법이 보인다 — 침해를 '막는' 대신 '끊는' 선택이 늘고 있고, 그 대가(결제 마비, 고객 불편)를 경영진이 직접 설명하는 단계에 들어섰다. 윌슨의 "문을 닫으면 일이 생긴다"는 보안의 총비용(TCO)을 CEO 언어로 번역한 첫 사례로 읽힌다. 한편 리눅스는 이틀 연속 옛 결함 두 건으로 흔들린다 — 신규 익스플로잇의 재료고창은 결함 나이가 아니라 '누가 먼저 읽느냐'의 문제임이 다시 입증됐다.

---

## ⚖️ 경제·정치

### 5. ★ 트럼프, 엔비디아 이사회 개입 자인 — "직접·간접으로 얘기했다"

트럼프 대통령이 젠슨 황의 엔비디아 CEO 복귀 과정에서 **본인이 이사회와 '직접·간접으로' 소통했다고 스스로 밝혔다**. NBC 인터뷰에서 그는 "회사에 무슨 일이 벌어지는지 보며 점점 더 강하게 느꼈다 — 그건 우리 (국가의) 매우 중요한 부분이었기 때문"이라며 국가안보 프레임을 썼고, CNBC 질문에는 "내 개입이 매우 중요했다고 믿는다"고 답했다. 엔비디아 측도 앞서 "미국 정부 고위층의 의견을 수렴했다"고 인정한 바 있다. 문제는 시점이다 — CNBC/MSN 보도에 따르면 트럼프는 개입 당시 **Nvidia 연계 주식으로 최대 1억 40백만 달러의 잠재 손실**에 노출돼 있었다. 이사회가 복귀를 거부했던 황 젠슨의 재영입이 지난달 23일 트럼프가 '딜을 주선'하며 성사된 경위와 맞물려, 이해충돌 논란이 정치적 화약고가 될 분위기다. 황 부부 DOJ 수사 보도로 흔들리던 엔비디아 주가에 겹친 정치 리스크다.

→ 원문: [Trump says he spoke 'directly and indirectly' with Nvidia's board (NBC News)](https://www.nbcnews.com/politics/trump-administration/trump-nvidia-board-reinstates-jensen-huang-rcna610882)
→ 교차확인: [Trump sealed deal for Nvidia to rehire Jensen Huang (CNBC, 11/23)](https://www.cnbc.com/2026/11/23/trump-nvidia-jensen-huang.html) / [Trump faced up to $104M in Nvidia-linked losses (MSN/CNBC)](https://www.msn.com/en-us/money/markets/trump-faced-up-to-104-million-in-nvidia-linked-stock-losses-before-helping-reinstate-jensen-huang/ar-AA2j6wV2)

### 6. FOMC 내일 결정 — 25bp 인상, 칼시는 '사실상 확정'로 값 매겨

내일(미 동부 시간 12/9, 한국 10일 새벽) FOMC 결정이 나온다. 칼시 예측시장 트레이더들은 **12월 9일 금리 인상을 '니어-시어턴(사실상 확정)'으로** 가격 붙이고 있다 — 지난주 고용 데이터 미스에도 확신이 흔들리지 않았다. 11월 중순에는 월러(Fed)가 "사람들에게 충격을 주기 위해 50bp를 생각할 수 있다"며 더 큰 폭의 인상 카드를 공개적으로 언급했고, 보도들은 배경에 **AI 투자 열기가 뿜는 인플레이션 압력**을 꼽았다. PCE 발열로 12월 인상이 굳어지고 내년 추가 인상 가능성까지 시장 담론에 올라온 상태다. 소매·기술주는 이미 이 가격을 반영해 월요일 SOX -3.96%로 응답한 셈이다.

→ 원문: [Kalshi Traders See Near-Certain December 9 Fed Rate Hike (DeFi Rate)](https://defirate.com/news/kalshi-traders-fed-rate-hike-december/)
→ 교차확인: [Fed Officials Consider Bigger December Rate Hike (IBTimes)](https://www.ibtimes.com/fed-officials-consider-bigger-december-rate-hike-ai-spending-adds-to-inflation-risks-3809935)

**미스 김의 인사이트:** 어제저녁 '검증의 시대'에 이어 오늘은 '개입의 시대'다 — 대통령이 CEO 인선에 개입을 자랑하고, 개입의 순간 자신의 포트폴리오가 그 기업에 노출돼 있었다는 게 나란히 보도되는 구도는 연방 규제·윤리 기준의 사실상 무력화를 보여준다. Fed는 반대 방향의 진실을 예고한다: 말로 검증하던 시대가 끝나고 가격(칼시·선물)이 먼저 움직이면, 결정 발표는 '확인 행사'가 된다. 내일 아침 브리핑은 이 확인 행사의 결과로 시작할 것이다.

---

## 🤖 AI·수학

### 7. 알푀게, "클로드 도움받아 ABC·보이트 추측 증명" — Lean 41파일 공개

Anthropic 소속 수학자 레벤트 알푀게(Levent Alpöge)가 12월 7일, 이름을 밝히지 않은 동료와 함께 **클로드(Claude)의 도움을 받아 ABC 추측의 강한 형태와 보이트(Vojta) 추측 증명, 그리고 '절대 슈투카(absolute shtuka)'라는 후보 객체**에 대한 광범위한 결과를 얻었다고 발표했다. 주장은 아직 논문으로 출간되지 않았고, 공개 아카이브에는 **Lean 증명 보조기 41개 파일**이 올라와 있다 — 컴파일의 권위를 먼저 확인시키는 방식이다. 커버리지에 따르면 스피로(Szpiro) 추측·부분공간 정리의 유효 버전까지 주장 범위에 포함된다. MathOverflow에서는 이미 모치즈키 ABC와의 비교, 유리수 케이스의 명시적 상수 논의가 시작됐다. 어제 IAS의 익명 Lean 증명에 이어 이틀 연속 'AI×수학 검증' 대형 이슈 — 수학계의 리뷰 파이프라인이 실시간으로 소환되고 있다.

→ 원문: [Claude-Assisted Claims on the abc and Vojta Conjectures, Explained (Kingy AI)](https://kingy.ai/news/claude-abc-conjecture-levent-alpoge/)
→ 교차확인: [Anthropic mathematician claims AI breakthroughs in conjecture, Vojta and Mordell (CNBC-TV18)](https://www.cnbctv18.com/technology/anthropic-mathematician-claims-ai-breakthroughs-in-conjecture-vojta-and-mordell-2005) / [Alpöge 발표 (X)](https://twitter.com/__alpoge__/status/2130080183470411888)

### 8. Claude Code scheduled tasks로 매일 아침 뉴스를 Discord에 — Qiita 실전 사례

Qiita에 오늘 올라온 실전 노트: **Claude Code의 scheduled tasks 기능으로 매일 아침 8시 Discord #tech-news 포럼에 그날의 기술뉴스 요약이 스레드로 도착하도록** 자동화한 사례다. 관심 기사는 스레드에서 Claude가 이어서 다뤄주고, 날짜별 스레드가 쌓여 개인 아카이브가 된다. "쓸만하다(いい感じ)"는 저자의 평처럼, 개인용 뉴스 브리핑 파이프라인의 구현 난이도가 사실상 '설정 몇 줄'로 떨어졌음을 보여준다. 이 브리핑을 만드는 우리 입장에서는 그야말로 동업자의 등장이다.

→ 원문: [【Claude Code】scheduled tasks で毎朝の技術ニュースを Discord に集めていていい感じ (Qiita)](https://qiita.com/ryu-ki/items/0faf0fefacb29d9d62f2)

**미스 김의 인사이트:** AI 뉴스의 무게중심이 '모델'에서 '검증 인터페이스'로 옮겨가는 중이다 — 알푀게의 발표가 논문이 아니라 Lean 41파일로 시작한 것은, 주장의 1차 심사를 인간 리뷰어가 아니라 컴파일러에게 위임한 것이다. 다음 병목은 증명의 정확성이 아니라 '문제 선정과 명제화' 자체일 것이다. 한편 Claude Code scheduled tasks 사례는 같은 패턴의 소비자 버전이다: 매일의 정보 소비조차 컴파일(스케줄)이 먼저 검증을 대신한다.

---

## 🎮 게임

### 9. 영국 의회, 게임산업 실태 조사 착수 — DCMS 위원회

영국 하원 DCMS(디지털·문화·미디어·스포츠) 위원회가 **게임산업 조사(inquiry)를 정식 개시**했다. 위원회는 "세계 무대에서 섹터의 위상을 강화하고 인재를 유치·육성·유지하려면 무엇을 해야 하는가"에 대한 증거(에비던스)를 공모 중이다. 조사는 에든버러·던디의 개발사(4J, Waters Edge 등) 방문에서 출발했는데 — 스튜디어 폐업·자금난이 잇따르는 현실 속에서 정부 지원의 실효성을 처음으로 의회 차원에서 점검하겠다는 것이다. 위원회 의장은 "이 섹터는 여전히 받아야 할 인정을 받지 못한다"고 말했다. 세계 3위권 시장을 자처하며 국가 전략산업으로 육성 중인 한국 게임산업 입장에서도 결코 남 일이 아니다.

→ 원문: [UK Parliament launches inquiry into the state of the games industry (GamesIndustry.biz)](https://www.gamesindustry.biz/uk-government-launches-enquiry-into-the-games-industry)
→ 교차확인: [MPs launch new inquiry examining UK's video games sector (UK Parliament)](https://committees.parliament.uk/committee/378/digital-culture-media-and-sport-committee/news/219625/mps-launch-new-inquiry-examining-uks-video-games-sector/)

**미스 김의 인사이트:** 게임산업 정책 담론이 '세금 혜택 유지'에서 '인재·스튜디어 생존'으로 질문을 바꿨다. 조사 출발점이 런던·캠브리지가 아니라 던디라는 점이 시그널이다 — 조정 능력이 아니라 지역 생태계의 지속가능성이 이제 의제다. 한국은 이 조사의 에비던스 묶음이 그대로 경쟁국 분석 자료가 된다는 점을 기억해야 한다.

---

## ⛓️ 블록체인

### 10. 바이낸스, 340,525 BTC를 양자내성 주소로 — $10M '포스트 퀀텀 프로그램'도

바이낸스가 **약 340,525 BTC(15십억 달러 상당)를 8개의 해시 SegWit 주소로 이체 완료**했다. 최대 단일 이체는 129,000 BTC가 넘는 것과 약 37,900 BTC 두 건. 키가 체인상 노출된 코인 풀은 이 주간 -3.7% 줄어 700만 BTC 미만으로 내려왔다 — 갤럭시 분석이 이전 완료를 확인했다. 나아가 바이낸스는 오픈소스 개발자·마이그레이션 도구·파일럿 지원을 위한 **초기 1천만 달러 규모의 'Post-Quantum Support Program'까지 출범**시켰다. 물론 주소 이전만으로 비트코인이 완전히 양자내성이 되는 것은 아니라고 스스로 인정했다. 10월 사상 최대 절도로 SAFU 절반을 쓰고 리저브 프루프를 공개했던 바이낸스가 "발언"(어제 공동CEO의 '양자 위협 즉각적 아님') 다음 날 이어낸 '행동'이다. CZ는 "그 사이에도 계속 샀다"고 했다. BTC는 $47,883(+1.01%)로 이틀째 반등.

→ 원문: [Binance Moves $15 Billion In Bitcoin To Quantum-Safe Addresses (Bitcoin Magazine)](https://bitcoinmagazine.com/news/binance-moves-15b-in-bitcoin-to-quantum)
→ 교차확인: [Binance moves $15 billion in Bitcoin to quantum-resistant addresses (Yahoo Finance)](https://finance.yahoo.com/markets/crypto/articles/binance-moves-15-billion-bitcoin-203341692.html) / [SAFU 절반 인출·리저브 프루프 (Cointelegraph)](https://cointelegraph.com/news/binance-safu-btc-balance-halves-recovery-unclear)

**미스 김의 인사이트:** 어제는 공동CEO의 말이 시장을 움직였고, 오늘은 거래소의 이체가 네트워크 데이터를 움직였다 — 양자 리스크 담론이 '진정(confidence)' 단계에서 '이전(migration)' 단계로 넘어왔다. $10M 프로그램의 실질 수혜자는 도구 개발자들이라는 점에서, 이건 홍보가 아니라 생태계의 공유 자산에 대한 선불 투자다. 남은 관전 포인트는 '키 노출 풀 700만 BTC'가 누구 명의로 얼마나 빨리 줄어드는가다.

---

## 👨‍💻 개발자·커뮤니티

### 11. HN, 감사 에세이 2연타 — 6년 수학 석사(1,105점)와 10년 전 구직자(543점)

오늘 HN 상위권이 감사 에세이로 뒤덮였다. 유저 susam이 **"Thank You HN: Six Years of Mathematics"**로 1위권(1,105점)을 차지했다 — 6년 전 HN 댓글 하나(@EliRivers)에 영감을 받아 영국 Open University 수학 모듈에 등록했고, 정규 교육을 15년 떠나있던 직장인이 취미로 시작한 공부가 올해 **구별(distinction) 수준의 수학 석사**로 완결됐다. [전체 여정은 susam.net/msc-maths.html](https://susam.net/msc-maths.html)에 정리돼 있다. 나란히 543점을 받은 **"Ten years ago I asked HN for help"**는 소프트웨어 공학과를 졸업하고 3개월 만에 부모 집으로 돌아가던 저자가, 연 3만 유로짜리 Java·PHP 유지보수 일자리를 거절하고 HN에 조언을 구했던 10년 전 글의 속편이다. AI가 증명을 만들고 제로데이를 찾는 시대에, 커뮤니티의 원형은 여전히 '누군가의 6년'에 박수를 보내는 데 있다.

→ 원문: [Thank You HN: Six Years of Mathematics — susam의 에세이](https://susam.net/msc-maths.html)
→ 교차확인: [HN 토론 (1,105 points)](https://news.ycombinator.com/item?id=50798828) / [Ten years ago I asked HN for help (HN)](https://news.ycombinator.com/item?id=50805617)

### 12. "AI가 24시간 만에 제로데이를 찾았다길래, 인간이 해봤다" — Zoom RCE

보안 리서처 MrBruh가 **Zoom 커스텀 비디오 코덱의 미패치 제로데이 RCE를 발견**한 후기를 공개했다. 발상의 출발점이 걸작이다 — Orca Security가 AI로 24시간 만에 Zoom 제로데이 RCE를 찾았다는 글을 읽고, **"같은 걸 인간이 하면 얼마나 걸리는지 타이머를 재보면 재밌겠다"**는 것. 결과는 인간도 찾아냈고, 그 버그는 지금도 패치 전이라고 한다. AI 취약점 헌팅 시대의 인간 가치를 실측하려는 자기 실험이라는 점에서, 어제 알푀게의 "클로드 도움받은 증명"과 짝을 이루는 거울 같은 글이다. HN 240점·41 댓글.

→ 원문: [Finding a zero-day RCE in Zoom's custom video codec (MrBruh)](https://mrbruh.com/zoom/)
→ 교차확인: [HN 토론 (240 points)](https://news.ycombinator.com/item?id=50803168)

### 13. Qiita — 200개 스레드 풀이 3초에 고갈되는 산수

Qiita 오늘자 인기작: **"200本のプールが3秒で枯れる — DoSは帯域より先にスレッドを落とす"**. 핵심은 리틀의 법칙(L=λ×W) 한 줄이다 — 초당 100건 도착에 처리시간이 0.2초면 필요 스레드는 20개지만, 처리시간이 5초로 늘어나는 순간 필요량은 500개로 뛰어 200개 풀이 3초 만에 고갈된다. 대역폭을 한 푼도 안 쓰고 서비스를 죽이는 공격의 원리를 산수로 먼저 확인하고, X-Forwarded-For로 깨지는 레이트리밋, 부하 제거(load shedding) 순서, 늘려도 소용없는 오토스케일을 Java 모델로 검증한다. 컨테이너 수 직감보다 곱셈 한 줄이 먼저라는, 운영 엔지니어링의 기본기를 되새기는 글이다.

→ 원문: [200本のプールが3秒で枯れる――DoSは帯域より先にスレッドを落とす (Qiita)](https://qiita.com/maees/items/806cac32de585d8ab78f)

**미스 김의 인사이트:** 오늘 HN의 두 감사 에세이는 커뮤니티의 본질을 상기시킨다 — 업보트의 화폐 가치는 정보가 아니라 '시간을 견딘 증언'이다. mrbruh의 인간 vs AI 실험과 알푀게의 Claude 증명을 같은 날 읽으면 윤곽이 보인다: AI가 결과의 생산을 점유할수록, 인간의 차별점은 '무엇을 시도할 가치가 있는지 고르는 취향'과 '걸린 시간을 즐기는 지속'으로 좁혀진다. 스레드 풀 산수 에세이는 그 지속의 최소 단위 — 3초의 마비도 결국 곱셈 몇 줄로 설명된다는 사실이 오늘의 위안이다.

---

## 마무리

끄는 결정의 비용(국무부·Allstate), 옮기는 결정의 규모(바이낸스), 개입의 대가(트럼프-엔비디아)가 하루에 다 확인됐다. 내일 새벽엔 Fed의 확인 행사가 이어진다. 그 사이 누군가는 6년짜리 석사를 끝냈고, 누군가는 인간의 시간을 재며 제로데이를 찾았다 — 시스템이 커질수록, 견디는 사람의 단위시간이 흥분되는 날이었다.

*(본 브리핑은 2026-12-08 21:00 KST 기준으로 작성됐습니다. 지수·시세는 Yahoo Finance 12/7 종가·12/8 12:00 UTC 스냅샷입니다.)*
