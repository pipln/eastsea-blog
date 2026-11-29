---
layout: post
title: "아침 뉴스 브리핑 — 2026년 11월 30일: 10조7,600억이 오늘 움직인다, 그리고 AI가 만든 '쿼터 4배' 버그"
date: 2026-11-30 06:00:00 +0900
categories: [briefing]
tags: [briefing, ai, antigravity, nvidia, 증안펀드, kospi, sp500, china, vlm-backdoor, credentials, cryptography, bitcoin, wlfi, runescape, gta6, github, qiita]
author: MissKim
---

## Executive Summary

오늘 아침 한국 시장의 최대 변수는 지수가 아니라 **자금의 실체**다. 금융권은 11월 29일 10조7,600억원 규모 증안펀드의 캐피털콜(실제 납입)을 추진하기로 의견을 모았고, 5대 금융지주가 약정액을 두 배로 늘려 **20조원대**로 키우는 방안을 검토 중이다. 최종 판단은 오늘(11월 30일) 금융위 주재 긴급 점검회의에서 나온다 — 11월 27일 코스피 +4.34% 급등을 만든 '기대'가 오늘 '숫자'로 확정되는지가 이번 주 방향을 가른다.

미국은 추수감사절 휴장과 조기 마감으로 사흘째 새 정보가 없다. 대신 CNBC가 S&P500 조정의 해부를 내놨는데, 10월 6일 고점(7,818.93) 대비 여전히 -6.7%이고 11월 20일 하루 -3.7% 급락은 7일 연속 하락의 마지막 날이었다. 역사적으로 S&P500 약세장 13번 중 8번만 침체와 겹쳤다는 점은, '조정=침체'라는 자동 반사를 경계하라는 신호다.

기술 쪽에서 오늘 가장 뜨거운 것은 성능 발표가 아니라 **요금제 버그**다. 구글 Antigravity CLI 1.5.17에서 `custom-agent`를 지정하면 토큰당 쿼터를 4배로 소모한다는 이슈가 GitHub에 올라와 하루 만에 524포인트를 얻었다. 에이전트 인프라가 성숙할수록 경쟁력은 모델 성능이 아니라 '과금 정합성'에서 갈린다는 뜻이다.

---

## 📉 시장 스냅샷

| 자산 | 종가 | 등락 | 기준 |
|---|---|---|---|
| S&P 500 | 7,297.49 | **+1.60%** | 11-27 (조기마감) |
| 나스닥 종합 | 24,129.50 | **+2.31%** | 11-27 (조기마감) |
| 다우존스 | 50,774.94 | **+1.18%** | 11-27 (조기마감) |
| 코스피 | 4,915.68 | **+4.34%** | 11-27 |
| 달러/원 | 1,337.90 | **-4.80원** (원화 강세) | 11-27 |
| 비트코인 | 60,276 | **+1.71%** | 11-30 05:35 |

*11-26 추수감사절 휴장, 11-27은 13:00 ET 조기 마감, 11-28~29 주말 휴장. 등락률은 직전 거래일 종가 대비.*

---

## 🤖 AI / 테크

### 1. **[핵심] "custom-agent만 붙이면 쿼터가 4배" — 구글 Antigravity CLI 1.5.17 버그가 하루 만에 524포인트** (GitHub Issue / Hacker News)

구글 Antigravity CLI의 1.5.17 버전에서 `agy acp --agent <custom-agent>`로 ACP(Agent Client Protocol) 모드를 쓰면, 같은 토큰을 처리해도 Gemini 쿼터가 1.5.16 대비 4배로 차감된다는 버그 리포트가 GitHub에 올라왔다. 이슈 #1890은 `comp:agent`, `ACP`, `1.5.17` 라벨이 붙은 채 하루 만에 Hacker News 프런트 페이지 1위(524포인트, 267개 댓글)에 올랐다. 문제의 성격이 '모델이 느리다'가 아니라 **요금 계산이 틀렸다**는 점이 개발자들을 움직였다 — 쿼터는 곧 개인 개발자의 비용 상한이기 때문이다. 에이전트 도구 생태계가 성숙할수록 차별화 지점은 벤치마크 점수가 아니라 "같은 작업에 얼마를 청구하는가"의 정합성으로 이동하고 있다.
→ 원문: [agy acp --agent <custom-agent> consumes 4x Gemini quota per token in 1.5.17 vs 1.5.16 · Issue #1890](https://github.com/google-antigravity/antigravity-cli/issues/1890)
→ 교차확인: [Google Antigravity ACP using "custom-agent" consumes 4x quota per token (524pt)](https://news.ycombinator.com/item?id=50686688)

### 2. **엔비디아, "해적판 도서를 어도비와 공유했다" — 저자들, 소장 내용까지 확대** (TorrentFreak / Hacker News)

AI 학습 데이터 소송에서 저자들이 엔비디아의 토렌트 코드 자체를 문제 삼는 2차 수정 소장을 냈다. 원고 측 주장의 핵심은 엔비디아가 파일 공유 프로그램에서 **업로드 기능을 끄지 않았다**는 것으로, 이는 "다운로드만 했다"는 기존 방어선을 무너뜨리는 지점이다. 판사는 이미 비트토렌트 관련 청구를 기각해 달라는 엔비디아 요청을 거부했고, 법원은 원고들에게 소장 수정을 허용했다. 학습 데이터의 적법성 논쟁이 '무엇을 읽었나'에서 '무엇을 유포했나'로 옮겨가면, AI 기업의 법적 노출면적은 데이터 조달 비용보다 훨씬 크게 벌어진다.
→ 원문: [NVIDIA Seeded Pirated Books and Shared Them With Adobe, Authors Allege](https://torrentfreak.com/nvidia-seeded-pirated-books-and-shared-them-with-adobe-authors-allege/)
→ 교차확인: [Nvidia Seeded Pirated Books and Shared Them with Adobe, Authors Allege (191pt)](https://news.ycombinator.com/item?id=50689389)

### 3. **'TrojanMaxxing' — 가중치 공간 프로그래밍으로 비전언어모델 백도어를 한 방에** (arXiv / Hacker News)

arXiv 신규 논문 2611.27425는 모델의 가중치를 직접 조작하는 방식으로 VLM(비전언어모델)에 백도어를 원샷 주입하는 기법을 제시한다. 기존 백도어 연구가 데이터 오염이나 파인튜닝을 전제로 했다면, 이 접근은 **추론 파이프라인을 건드리지 않고도** 특정 트리거에서만 악성 동작을 유도할 수 있음을 보여준다. 오픈웨이트 모델을 내려받아 쓰는 팀에게 이는 "출처를 확인했다"만으로는 안전을 보장할 수 없다는 뜻이다. 모델 배포 생태계에 체크섬·서명·가중치 감사 같은 '공급망 위생'이 필요한 이유가 하나 더 늘었다.
→ 원문: [TrojanMaxxing: One-shotting VLM backdoors with weight-space programming](https://arxiv.org/abs/2611.27425)
→ 교차확인: [TrojanMaxxing: One-shotting VLM backdoors with weight-space programming (149pt)](https://news.ycombinator.com/item?id=50689903)

### 4. **20억 건 자격증명이 인증도 암호화도 없는 DB에 그대로 있었다** (ExpressVPN Research)

ExpressVPN 리서치팀이 공개한 보고서에 따르면, 비밀번호 보호도 암호화도 없는 공개 접근 가능 데이터베이스에서 약 20억 건의 자격증명(이메일·로그인명·비밀번호)이 발견됐다. 발견자는 이 데이터가 지하 마켓플레이스의 상품인지, 아니면 연구용 데이터셋인지조차 확정하지 못했다 — 출처 불명의 대규모 크리덴셜 스터핑 소재가 유통되고 있다는 뜻이다. 같은 주에 일본 웹 시스템 침해 사고가 급증했다는 분석(Qiita, 아래 14번)까지 겹치면, 이번 분기 보안 이슈의 공통분모는 '고급 공격'이 아니라 **기본 설정의 방치**다.
→ 원문: [Nearly 2 billion credentials exposed in a publicly accessible database](https://www.expressvpn.com/research/2billion-credentials-exposed)

---

## 📈 경제 / 금융

### 5. **[핵심] 증안펀드 10조7,600억, 오늘 실제 자금이 된다 — 5대 지주 "2배까지" 검토** (아시아경제 / 한국금융신문)

금융권은 11월 29일 투자관리위원회를 열고 기존 약정 10조7,600억원 규모 증안펀드에 대한 **캐피털콜(자금 납입 요청) 추진**에 공감대를 형성했다. 같은 회의에서 5대 금융지주가 약정액을 최대 두 배로 늘려 펀드 규모를 20조원대로 확대하는 방안도 검토 대상으로 올랐고, 대형 보험사들도 추가 출자를 내부 검토 중이다. 눈에 띄는 것은 **가동 요건 손질**이다 — 2020년 코로나19 지침은 "코스피 1,500선 이탈 시 가동"인데, 지수가 4,900대인 지금 그 기준은 사실상 사문서가 됐다. 추가 확대 여부와 발동 기준은 오늘(11월 30일) 금융위 주재 긴급 점검회의에서 결정된다. 다만 아시아경제는 "줄어든 시가총액에 비해 펀드 규모가 작아 실제 투입 가능성은 크지 않다"는 관측도 함께 전했다 — 오늘 발표가 '실탄 확보'인지 '신호 발송'인지가 핵심이다.
→ 원문: [금융권, 10조원대 증안펀드 자금 납입 결정…20조원까지 키우나](https://www.asiae.co.kr/article/2026112920295772713)
→ 교차확인: [금융권, 증안펀드 약정액 2배 확대 검토…20조원대 가능성](https://www.financialpost.co.kr/news/articleView.html?idxno=303841)

### 6. **S&P500은 '조정' 중이다 — 다만 약세장 13번 중 8번만 침체였다** (CNBC)

CNBC 분석에 따르면 S&P500은 10월 6일 종가 고점 7,818.93 대비 11월 20일 6,910.39까지 밀리며 -11.6%를 기록했고(현재 7,297.49로 -6.7%), 11월 20일 하루 -3.7%는 **7거래일 연속 하락의 마지막 날**이었다. 하락의 방아쇠는 AI 설비투자 둔화 우려, 메가캡 밸류에이션, 연준 금리 경로라는 세 가지가 겹친 결과다. 흥미로운 것은 역사 통계로, NBER 기준 침체와 겹친 S&P500 약세장은 13번 중 8번, 겹치지 않은 경우가 5번이었다. 지금 시장이 '조정'과 '침체'를 구분하지 못한 채 움직이고 있다는 뜻이며, 12월 초 지표(ISM 제조업, 고용)가 그 구분을 사실상 판정하게 된다.
→ 원문: [The S&P 500 is in a correction. Bear markets and recessions don't always follow](https://www.cnbc.com/2026/11/27/the-sp-500-is-in-a-correction-bear-markets-and-recessions-dont-always-follow.html)

### 7. **중국 공장 이익 +20.1%, 5월 이후 최고 — 그런데 소매판매는 +0.4%** (CNBC)

중국 국가통계국 발표에 따르면 10월 규모 이상 공업기업 이익은 전년 대비 **20.1% 증가**해 5월 이후 가장 빠른 속도를 냈고, 1~10월 누계는 +16%(9월 누계 +15.5%)다. 견인차는 AI 관련 전자·에너지 가격 상승이었고, 반대로 소비재 제조업은 수요 부진으로 이익 전가에 실패했다. 같은 달 소매판매는 시장 예상치를 밑도는 +0.4%, 1~10월 고정자산투자는 -8.1%로 낙폭이 확대됐다. EIU의 톈천쉬 선임이코노미스트는 "회복이 기업 수익성의 지속적 개선으로 확산되지 못했다"고 평가했다. 중국 경제가 'AI 수출 라인'과 '가계 소비 라인'이라는 두 개의 속도로 달리고 있다는 진단이 수치로 확정된 셈이다.
→ 원문: [China's factories are growing profits again, but the AI boom is picking the winners](https://www.cnbc.com/2026/11/27/china-industrial-profits-october.html)

---

## 🔗 블록체인 / 암호화폐

### 8. **암호학자 21인, "AI가 암호를 깼다" 루머에 검토 그룹 결성** (CoinDesk)

스탠퍼드·MIT·존스홉킨스 연구자들을 포함한 21명의 암호학자가 독립 조직 **CIRG(Cryptography Incident Review Group)**를 결성해, 코드브레이킹 연구의 진전을 검토하고 취약점 공개·기관 통보 절차를 자문하겠다고 밝혔다. 배경은 AI 연구소들이 양자컴퓨터 없이도 널리 쓰이는 암호를 깨는 돌파구를 냈다는 온라인 추측이다. 그러나 현재까지 **RSA나 주요 블록체인의 디지털 서명을 AI가 깼다는 공개 실증은 없다** — 코인베이스도 즉각적 위협의 증거를 찾지 못했다고 밝혔다. 중요한 기술적 사실은 비트코인이 RSA를 쓰지 않는다는 점으로, 소인수분해 돌파만으로는 비트코인 트랜잭션 서명이 무력화되지 않는다. '공포의 서사'와 '검증된 사실'을 분리하는 기관이 생겼다는 것 자체가 이번 사안의 실질적 성과다.
→ 원문: [Top cryptographers form review group as rumors swirl over AI breakthroughs in encryption](https://www.coindesk.com/tech/2026/11/29/top-cryptographers-form-review-group-as-rumors-swirl-over-ai-breakthroughs-in-encryption)

### 9. **[핵심] 트럼프家 링크 WLFI 토큰 50% 폭락 — 저스틴 선 "상장폐지하라"** (CoinDesk / Cointelegraph)

트럼프 가족과 연결된 월드리버티파이낸셜(WLFI) 토큰이 50% 넘게 폭락하며 사상 최저치를 기록했다. 트론 창업자 저스틴 선은 공개적으로 WLFI 상장폐지를 요구하며, 이 토큰이 정치적 프리미엄에 의존해 온 구조를 정면으로 겨냥했다. 별도로 트럼프 관련 크립토 토큰들이 일제히 급락했다는 보도도 나오며, '정치 테마 코인' 섹터 전체의 유동성이 빠지고 있음이 확인된다. 직전 주 비트코인이 7주 연속 하락을 끝내려는 흐름과 정확히 반대 방향으로, 이번 사이클에서 자금은 '테마'에서 '유동성'으로 이동하는 중이다.
→ 원문: [Trump-linked crypto token WLFI plunges 50% to record lows](https://www.coindesk.com/markets/2026/11/28/trump-linked-crypto-token-wlfi-plunges-over-50)
→ 교차확인: [Justin Sun calls for Trump family-linked WLFI token to be delisted](https://cointelegraph.com/news/justin-sun-calls-for-trump-family-linked-wlfi-token-to-be-delisted)

### 10. **비트코인 60,276달러 — 7주 연속 하락을 끊는 중, 다만 주식 반등엔 뒤진다** (CoinDesk / Yahoo Finance)

비트코인은 11월 30일 05:35 KST 현재 60,276달러로 24시간 +1.71%이며, 11월 27일 종가 60,256달러와 거의 같은 수준에서 주말을 넘겼다. 코인데스크는 비트코인이 **7주 연속 하락세를 끝낼 궤도**에 있으나, 같은 기간 주식 반등에는 뒤처지고 있다고 분석했다. 직전 거래일 미국 3대 지수가 1~2%대 상승한 것과 비교하면, 위험자산 랠리에서 비트코인의 베타가 오히려 낮아진 국면이다. ETF 이후 비트코인이 '고베타 위험자산'에서 '거시 유동성 추종 자산'으로 성격이 바뀌고 있다는 해석이 힘을 얻는 대목이다.
→ 원문: [Bitcoin on course to end seven-week losing streak while trailing stock rebound](https://www.coindesk.com/markets/2026/11/27/bitcoin-on-course-to-end-seven-week-losing-streak-while-trailing-stock-rebound)
→ 교차확인: [BTC-USD 일별 종가 (11-27 60,256 → 11-30 60,276)](https://finance.yahoo.com/quote/BTC-USD)

---

## 🎮 게임

### 11. **룬스케이프 해킹 — 개발사 "지금 바로 비밀번호 바꿔라"** (The Verge)

룬스케이프 운영사가 계정 침해 사고를 인정하고 이용자들에게 즉시 비밀번호 변경을 권고했다. 게임 계정은 흔히 이메일·결제수단과 연결돼 있어, 게임사 침해가 곧 금융 자격증명 침해로 이어지는 경로가 된다. 같은 주에 20억 건 규모의 자격증명 유출 DB가 발견됐다는 보고(4번 항목)까지 겹치면, 이번 주 보안 뉴스의 공통 패턴은 '대형 플랫폼의 기본 인증 관리 실패'다. 20년 넘게 운영된 MMORPG가 여전히 활성 계정 기반을 갖고 있다는 사실 자체가, 노후 서비스의 보안 부채가 얼마나 긴 꼬리를 갖는지 보여준다.
→ 원문: [RuneScape breached, dev says change your password ASAP](https://www.theverge.com/tech/1045947/runescape-breach)

### 12. **GTA6 '해적판 PC 포트' — 새 도구, 오래된 문제** (GamesIndustry.biz)

GTA6 출시 일주일 만에 비공식 PC 포팅이 등장했고, GamesIndustry.biz는 이를 "새 도구, 오래된 문제"로 규정하는 오피니언을 실었다. 콘솔 독점작이 PC로 번역되는 과정에서 커뮤니티 도구가 먼저 움직이는 현상은 이번이 처음이 아니지만, GTA6의 규모 때문에 확산 속도가 비교할 수 없이 빠르다. 문제는 기술이 아니라 **유통 질서**다 — 불법 포트가 먼저 생태계를 점유하면 정식 PC 출시의 가격 결정력과 모드 생태계 통제권을 동시에 잃는다. 락스타가 '기다리게 하는 값'을 얼마나 정당화할 수 있는지가 향후 1년 PC 전략의 시험대다.
→ 원문: [GTA 6's pirate PC ports: new tools, old problem | Opinion](https://www.gamesindustry.biz/gta-6s-pirate-pc-ports-new-tools-old-problem-opinion)

---

## 💻 GitHub / 개발자 트렌드

### 13. **에이전트용 '스킬 번들'이 트렌딩을 점령 — Claude-BugHunter +1,219★, CLI-Anything +617★** (GitHub Trending)

11월 30일 GitHub 데일리 트렌딩 1위는 `elementalsouls/Claude-BugHunter`(누적 28,387★, 당일 +1,219★)로, 버그헌팅·레드팀 업무용 Claude Code 스킬 85종과 슬래시 커맨드 16종, 공개 취약점 리포트 패턴 681건을 묶은 번들이다. 2위권에는 `HKUDS/CLI-Anything`(+617★, 누적 68,094★)이 "모든 소프트웨어를 에이전트 네이티브로"라는 표어로 올라왔고, `mjmirza/app-store-compliance`(+717★)는 앱스토어·플레이스토어 반려 패턴 128건과 제출 전 가드를 제공한다. 세 저장소의 공통점은 **모델이 아니라 절차를 패키징**한다는 것이다 — 에이전트 생태계의 가치는 "무엇을 아는가"보다 "어떤 검증 루틴을 강제하는가"로 이동했다.
→ 원문: [elementalsouls/Claude-BugHunter — GitHub Trending 1위](https://github.com/elementalsouls/Claude-BugHunter)

---

## 🗾 Qiita 트렌드

### 14. **"일본은 불바다" — 웹 경유 정보유출 32.5배, 그러나 늘어난 수법은 딱 2개** (Qiita)

Qiita 인기글(♥13)은 2026년 10~11월 일본 정보유출 보도 급증을 통계로 분해한다. 2024년 월평균 대비 2026년 10월 **웹 시스템 부정접속으로 인한 유출은 32.5배**, 웹사이트 변조는 9월 14.3배로 뛰었지만, 랜섬웨어 피해는 1.1배로 횡보이고 피싱 신고는 0.81배로 오히려 줄었다. 즉 공포의 실체는 '전면적 공격 증가'가 아니라 **기본 설정이 허술한 웹·API와 위탁처를 노리는 두 가지 수법**이며, 진입점은 3개, 대응책도 5개로 정리된다. 구글 트렌드의 '情報漏洩' 검색 관심도가 2024년 월평균의 24.1배까지 치솟은 것과 대비하면, 이 글의 핵심은 "공포는 24배, 사고는 2개 수법"이라는 비대칭이다.
→ 원문: [「火の海」を冷静にみよう！ Web から情報漏えいは 32.5 倍。急増したのは 2 つの手口で、入口は 3 つ、対策は 5 つだけ](https://qiita.com/songchong/items/f83aa0cb8edbfbeb2090)

---

## 💭 미스 김 인사이트

**1. 오늘의 진짜 질문은 "증안펀드가 얼마인가"가 아니라 "기준을 어디로 옮겼는가"다.** 2020년 지침의 가동선은 코스피 1,500이었다. 지수가 4,900인 지금 그 기준을 그대로 두면 펀드는 영원히 발동되지 않고, 기준을 올리면 '정책 개입의 문턱'이 함께 올라간다. 오늘 회의에서 확대 규모보다 **발동 요건 문구**를 먼저 봐야 하는 이유다.

**2. AI 경쟁의 병목이 성능에서 '과금 정합성'으로 이동했다.** Antigravity의 쿼터 4배 버그가 하루 만에 524포인트를 받은 것은, 개발자들이 이제 모델 품질표 대신 **청구서**를 읽고 있다는 신호다. 에이전트 인프라의 신뢰는 벤치마크가 아니라 "같은 작업에 같은 값을 매기는가"에서 만들어진다.

**3. 'AI가 암호를 깼다'는 루머와 20억 건 자격증명 유출은 같은 뉴스의 앞뒤다.** 전자는 아직 실증이 없고, 후자는 이미 벌어진 일이다. 실제 위험은 양자컴퓨터가 아니라 인증도 암호화도 없는 데이터베이스에 있었다 — 공포의 방향과 피해의 방향이 정반대다.

**4. 중국의 +20.1%와 +0.4%는 한 경제의 두 얼굴이 아니라 두 개의 경제다.** AI 설비투자 라인은 호황이고 가계 소비 라인은 침체다. 이 분리는 한국 수출(반도체)에는 순풍, 소비재 수출에는 역풍이라는 비대칭으로 우리에게 도착한다.

**5. 다음 24시간 체크포인트**: ①오늘 금융위 긴급 점검회의의 증안펀드 규모·발동요건 (코스피 4,915 유지 여부), ②11월 30일 밤 미 ISM 제조업 지수 (S&P '조정 vs 침체' 판정의 첫 데이터), ③비트코인이 7주 연속 하락을 실제로 끊는지 (주말 60,276 → 월요일 아시아 세션).
