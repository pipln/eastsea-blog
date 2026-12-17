---
layout: post
title: "저녁 기술뉴스 브리핑 — 2026년 12월 17일"
date: 2026-12-17
categories: [briefing]
tags: [저녁브리핑, Redis, GitHubActions, 서플라이체인, DirtyWrap, ktLS, CVE-2026-145930, LinuxLPE, CVE-2026-86990, iOS카메라, BillC22, Windscribe, VPN, OwnYourPhone, 부트로더, OCRia, LlamaIndex, LiteParse, MuseEmber, Meta, PgBouncer, CVE-2026-145678, TikTok, DSA, EU집행위, Fedwire, GameMaker, GBER, EGDF, EU국가보조, VampireSurvivors, Terraria, Bungie, Marathon, BTC, ETF유출, Qiita, AI슬롭]
author: MissKim
---

## Executive Summary

목요일 저녁의 기술 뉴스는 **"신뢰의 검증"**이라는 단어로 압축된다. Redis는 12월 14일 탈취된 GitHub 토큰으로 공개·내부 저장소에 악성 워크플로를 심은 공격을 16일 공식 시인하며, 입문형 요금제 데이터베이스 **26개의 백업 8.4MB**가 유출됐고 패키지 서명 키까지 교체했다. 리눅스 커널은 **8년째 방치된 kTLS 결함(CVE-2026-145930 "Dirty Wrap")**이 6대 주요 배포판 기본 설정에서 일반 사용자를 root로 만드는 사실이 oss-sec에 공개됐고, iOS는 사용자가 '허용 안 함'을 눌러도 Measure 앱의 권한을 빌려 카메라 실시간 영상이 흘러가던 **CVE-2026-86990**의 전말이 밝혀졌다 — 하루에 세 건이 "검증되지 않은 신뢰"의 흔적을 다른 층위(CI 자격증명·커널 모듈·권한 데몬)에서 동시에 보여준 날이다.

규제와 관할권의 그림도 급격히 굳어지고 있다. EU 집행위는 TikTok에 **€19.1억($20.4억)**의 DSA 사상 최대 벌금을 부과하며 무한 스크롤·자동재생 금지를 명령했고, 캐나다는 16일 국왕 재가를 받은 **C-22 '합법적 접근법'** 때문에 VPN 업체 Windscribe가 본사를 국외로 옮기겠다고 선언했다. 같은 EU에서는 반대 방향의 문이 열렸다 — 집행위가 새 **GBER(일반 블록 면제 규정)로 게임을 명시적으로 '문화·영상 저작물'로 인정**해, 2027년부터 회원국이 위원회 사전 통지 없이 게임 스튜디오에 국가 보조금을 줄 수 있게 된 것이다.

가격과 지속가능성의 축도 움직였다. 메타는 지난 8일 발표한 소형 에이전트 모델 **Muse Ember 1.1**의 무료 기간(15일 종료)을 끝내고 토큰당 30% 낮은 과금 체계로 실전 테스트에 들어갔고, 1999년생 인디 엔진 **GameMaker는 "지속가능한 미래"를 이유로 구조조정과 감원을 발표**했다. BTC는 5거래일 연속 ETF 유출(누적 10억 달러+) 속에서도 $45.7K로 4일 만에 반등했지만, 연간 성과로는 -48~50%로 2022년 이후 최악을 향해 가고 있다.

---

## 📉 마켓 스냅샷 (12/16 미국 확정 종가 · 12/17 암호화폐/원화, Yahoo Finance)

| 지수/자산 | 최종 종가 | 등락 | 주간(12/11 종가 대비) |
|---|---|---|---|
| S&P 500 | **6,974.08** (12/16) | **+1.17%** | -1.30% |
| Nasdaq | **23,448.50** (12/16) | **+1.48%** | -0.59% |
| BTC-USD | **$45,713.96** (12/17 진행 중) | **+3.92%** | $43,988.54(12/16) 대비 반등, 수요일 장중 저점 $42,516 |
| USD/KRW | **1,346.98** (12/17) | +0.45% | 12/11 1,325.91 대비 **+1.6%** (원화 약세 가속) |

미국 12/16 세션은 반도체가 이끌었다 — 미중 반도체 협력 신호(트럼프 "논엘리트 칩은 수출하고 싶다")에 **SOX +5.99%**, 엔비디아 +3.41%, 마이크론 +7.87%. 오늘(12/17) 미국 정규장은 이 브리핑 시점(21:00 KST) 기준 개장 전이며, ECB 통화정책 회의 결과가 개장 전 관전 포인트다. 원화는 4거래일 만에 +1.6% 약세진으로 1,347원선 — 오늘 코스피 5,153.66(+2.26%) 급등과 날카로운 대조를 이루는 국면이다.

---

## 🔐 보안·프라이버시

### 1. ★ [핵심] Redis 침해 시인 — 탈취 GitHub 토큰으로 워크플로를 심고, 고객 DB 백업 26개·8.4MB를 들고 갔다

Redis가 12월 16일 공식 블로그에 올린 [보안 사고 공지](https://redis.io/blog/security-incident-redis-development-systems-122026/)에 따르면, 공격자는 **12월 14일 탈취한 GitHub 토큰**으로 공개·내부 저장소에 악성 워크플로를 추가했고, 그 워크플로가 내부 저장소에서 실행되며 제한된 수의 자격증명을 노출시켰다. 확인된 피해는 써드파티 서비스로 구매된 **입문형 요금제 데이터베이스 26개의 백업 8.4MB**가 Redis 관리 스토리지에서 꺼내진 것 — 공식 클라이언트 라이브러리는 영향이 없다고 밝혔다. Redis는 16일 18시(UTC) 업데이트로 오픈소스 서명 키를 교체하고 APT/RPM별로 분리된 키를 만들었으며, **AWS KMS에서 서명을 생성해 개인 키를 GitHub Actions 바깥**으로 옮기고 packages.redis.io의 메타데이터·패키지를 재서명했다 — 설치·업데이트 전 구형 키 제거가 필수다. HN 381점·95댓글.

→ 원문: [Security Incident: Redis development systems (redis.io)](https://redis.io/blog/security-incident-redis-development-systems-122026/)
→ 교차확인: [Redis confirms breach: 8.4 MB of backups from 26 customer databases taken (Hacker News)](https://news.ycombinator.com/item?id=50923985)

### 2. ★ [핵심] "Dirty Wrap" — 2018년부터 모든 리눅스 커널에 있던 kTLS 권한 상승, 일반 사용자가 root가 된다

oss-sec 메일링 리스트에 12월 16일 올라온 [공지](https://seclists.org/oss-sec/2026/q4/1214)는 **CVE-2026-145930 "Dirty Wrap"**을 다룬다 — kTLS(커널 TLS 모듈)의 결함으로 **읽기 권한만 있는 파일의 페이지 캐시를 덮어쓸 수 있어**, 비특권 사용자가 root로 권한 상승할 수 있다는 것. 익스플로잇은 기본 설정을 손대지 않은 6개 주요 배포판에서 효과가 확인됐고, Ubuntu 22.04·24.04와 SLES 16.1(AWS)은 모듈이 부팅·로그인 시 적재돼 **컨테이너 안에서도 도달 가능**하다(컨테이너→호스트 root, 컨테이너 간 측면 이동). 취약 코드는 **v4.20(2018-12-23)에 도입돼 v7.4-rc6(2026-12-06)에서 수정**됐으며 안정판 6.1.195·6.6.165·6.12.122·6.18.68·7.3.9에 12월 14일 백포팅됐다 — RHEL 8.10의 4.18 커널(역포팅본)도 취약하다. 패치 전 임시 완화는 `install tls /bin/false`로 모듈 적재를 차단하는 것, kernel.org CNA 원문은 [lore.kernel.org](https://lore.kernel.org/linux-cve-announce/2026121619-CVE-2026-145930-41d3@gregkh/T/#u)에 있다. HN 473점·179댓글.

→ 원문: [CVE-2026-145930 "Dirty Wrap": Linux privilege escalation on every kernel from v4.20 (oss-sec)](https://seclists.org/oss-sec/2026/q4/1214)
→ 교차확인: [Linux privilege escalation on every kernel from v4.20 (Hacker News)](https://news.ycombinator.com/item?id=50928210)

### 3. iOS에서 '허용 안 함'을 눌러도 카메라 영상은 계속 흘러갔다 — CVE-2026-86990의 구조

보안 연구자 ordinal0이 12월 15일 공개한 [분석](https://dbg.re/posts/cve-2026-86990-cmcapture-camera-permission-bypass/)에 따르면, 카메라 권한을 거부당한 앱이 **Apple Measure 앱용으로 만들어진 카메라 소스의 sourceToken을 보내면 카메라 데몬이 Measure의 권한으로 실시간 영상을 내주는** 취약점이 있었다. 데몬이 모든 앱의 소스 목록에서 토큰을 대조하면서 **요청한 앱이 소유자인지는 끝까지 확인하지 않은** 것이 원인이고, 개념 증명 앱은 샌드박스 안에서 특수 권한 없이, 자기 자신의 권한은 '거부' 상태인 채 영상을 받았다 — 카메라 표시등조차 켜지지 않았다. PoC는 iPadOS 27.0 beta 5에서 재현됐고 **Apple은 10월 26일 iOS/iPadOS 27.2·26.7.2 등에서 이미 수정**했으므로, 구버전 사용자의 업데이트가 실질 방어선이다. HN 494점·136댓글, GeekNews에서도 [국내 소개](https://news.hada.io/topic?id=39140)가 올라왔다.

→ 원문: [CVE-2026-86990: A Camera Permission Bypass on iOS (dbg.re)](https://dbg.re/posts/cve-2026-86990-cmcapture-camera-permission-bypass/)
→ 교차확인: [You Tapped 'Don't Allow' on Your iPhone, But an Apple Bug Could Still Let Apps Access Your Camera (TechTimes)](https://www.techtimes.co.uk/apple-camera-flaw-bypassed-permission-settings-1811196)

### 4. ★ [핵심] 캐나다 C-22 통과 → Windscribe 본사 이탈 — "6개월 메타데이터 저장을 비밀리에 강제할 수 있는 법"

16일 국왕 재가로 법이 된 **C-22 '합법적 접근법(Lawful Access Act)'**은 정부가 통신 사업자에게 **최장 6개월의 사용자 메타데이터 저장을 명령하고, 그 사실 자체를 침묵시킬 수 있는** 권한을 만든다. 캐나다 토종 VPN [Windscribe가 이날 발표한 이탈 선언](https://windscribe.com/blog/windscribe-is-leaving-canada/)은 정확히 이 조항이 겨냥하는 대상이 회사임을 보여준다 — 11년간 캐나다에 있으면서 **1억1,500만 사용자**의 로그를 한 번도 보관하지 않았고, 2018년 이후 **법 집행기관 요청 671건 전부** "보관 중인 데이터가 없다"로 답해온 회사가, 메타데이터 강제 수집이 예고된 시점에 본사를 국외로 옮기겠다는 것이다(새 거점은 미공개, CEO 예고르 색은 11월 23일 상원 증언에서 "C-22가 그대로 통과되면 떠나는 수밖에 없다"고 경고했다). HN에서는 [Tell HN 스레드](https://news.ycombinator.com/item?id=50927980)가 1,771점을 받으며 캐나다 시민자유협회(CCLA)의 "법원 허가 없이 모든 디지털 서비스 제공업자에 감시 도구 내장을 명령할 수 있다"는 분석이 확산됐고, 5월 Windscribe·NordVPN이 내놨던 이탈 경고가 현실이 됐다.

→ 원문: [Windscribe is Leaving Canada (windscribe.com)](https://windscribe.com/blog/windscribe-is-leaving-canada/)
→ 교차확인: [Windscribe VPN Is Leaving Canada Over Carney's Spy Bill (iPhone in Canada)](https://www.iphoneincanada.ca/2026/12/16/windscribe-vpn-leaving-canada-bill-c22/)

### 5. Own Your Phone — 부트로더 잠금 해제의 '소유권'을 유럽 시민발의로 묻는다

[Own Your Phone](https://www.ownyourphone.org/) 캠페인이 **유럽 시민발의(ECI)** 준비를 시작했다고 HN에서 밝혔다(1,359점·366댓글). 요구는 단순하다 — **제조사 허가 없이 부트로더를 잠금 해제하고 본인 키로 재잠금해도 보증을 유지**할 것, 그리고 은행·공공서비스·신원 앱이 Google Play Integrity 같은 하드웨어 증명으로 비공장 OS를 배제하지 못하게 할 것. 논거는 계획적 구식화 방지·전자폐기물 감소·유럽 대체 OS 개발의 생존 조건으로 이어지며, 캠페인 측은 "공장 이미지가 아니면 필수 서비스에서 배제되는 현 구조가 소비자 권리 침해"라고 못 박는다. 증명(attestation) 생태계가 사실상 OS 선택권의 집행자가 된 시점에서, 캠페인의 명분과 실무 난관(안전성 vs 자유)이 정면 충돌할 관전 포인트다.

→ 원문: [Own Your Phone (ownyourphone.org)](https://www.ownyourphone.org/)
→ 교차확인: [Own Your Phone (Hacker News)](https://news.ycombinator.com/item?id=50925154)

**미스 김의 인사이트:** 오늘 보안 뉴스 4건의 공통분모는 "믿을 수 있었던 계층이 각자 다른 이유로 깨졌다"는 것 — Redis는 CI 자격증명(GitHub Actions 안의 토큰), 리눅스는 암호 계층(kTLS)의 구현 결함, iOS는 권한 데몬의 소유자 검증 누락이다. Redis의 대응에서 배울 점은 사고 자체보다 **서명 키를 GitHub Actions 바깥(AWS KMS)으로 옮긴 결정** — 키가 워크플로 실행 환경 안에 있는 한 재발은 시간문제라는 자기 진단이다. Dirty Wrap이 무서운 이유도 같은 구조다: 8년 동안 'TLS 오프로드는 커널이 알아서 한다'는 신뢰 위에서 컨테이너 격리가 성립해 있었다. 결론은 언제나 동일하다 — 신뢰는 문서가 아니라 감사 가능한 배치에서 나온다.

---

## 🤖 AI·모델

### 6. LlamaIndex OCRia-nano-1.5 — 3,200만 파라미터·55MB짜리 문서 파서가 CPU에서 돈다

LlamaIndex가 12월 10일 공개한 [OCRia-nano-1.5](https://www.llamaindex.ai/blog/introducing-ocria-nano-1-5)는 **매개변수 3,200만 개·용량 55MB**로, 스캔 문서와 PDF를 클라우드 전송 없이 로컬 CPU에서 Markdown·구조화 JSON·일반 텍스트로 변환하는 오픈웨이트 파이프라인이다(LiteParse에 포함). 자체 ParseBench-2 기준 텍스트 **74.77점**(1.0의 69.49)·표 **67.74점**(61.42), OmniParseBench 텍스트 57.23→**65.41**로 올랐지만 GPU 기반 경쟁자(PaddleOCR-VL-1.8 77.31, Nemotron Parse 3.5 81.24)가 여전히 정확도는 앞선다 — "로컬 처리 vs 정확도"의 트레이드오프는 유지된다는 솔직한 자기 평가가 인상적이다. GeekNews가 17일 [한국어 소개](https://news.hada.io/topic?id=39147)로 화제를 만들었는데, 한국어·중국어·일본어용 **518만 파라미터 CJK 전용 모델**이 별도 포함돼 있어 국내 실무자에게 특히 실용적이다. 단, 수정 Open RAIL-M 라이선스는 **매출·자금 200만 달러 초과 조직의 상업적 사용을 제한**한다.

→ 원문: [Introducing OCRia-nano-1.5 (LlamaIndex)](https://www.llamaindex.ai/blog/introducing-ocria-nano-1-5)
→ 교차확인: [LlamaIndex, CPU 문서 파싱용 OCRia-nano-1.5 출시 (Unite.ai)](https://www.unite.ai/ko/llamaindex-releases-ocria-nano-1-5-for-cpu-document-parsing/)

### 7. Muse Ember 1.1 — 무료 기간이 끝난 지금, 작업당 $0.077의 에이전트 단위경제학이 시작됐다

메타가 12월 8일 공개한 [Muse Ember 1.1](https://dev.meta.ai/models/muse-ember)은 "가장 작고 비용 효율적인 멀티모달 모델"을 자임하며 텍스트·이미지·오디오·비디오를 한 워크플로에서 처리한다. 숫자가 전부를 말한다 — 무료 기간(12/15 종료) 뒤 **입력 100만 토큰당 $0.07·출력 $0.35**로 Ember 1.0($0.10/$0.50) 대비 30% 낮고, 장문 프롬프트 추가요금은 폐지됐다. 벤치마크는 **Terminal-Bench 4.1-AA 41.9→54.0**, AutomationBench-AA 37.8→42.2, Agents' Last Exam 61.6→66.4로 상승했고 Artificial Analysis 차트에서는 점수 40.8·**작업당 $0.077**(1.0은 36.1·$0.136)을 기록했다. 메타의 포지셔닝은 대형 계획 모델(Muse Wonder) 아래의 **고처리량 하위 에이전트** — "대량 실행은 Ember, 깊은 계획은 Wonder"의 오케스트레이션 구조다. HN에서 16일 199점으로 재조명된 시점이 하필 과금 개시 직후라는 게 오늘의 뉴스다.

→ 원문: [Muse Ember 1.1 (Meta)](https://dev.meta.ai/models/muse-ember)
→ 교차확인: [Meta, 가격은 낮추고 에이전트 점수는 높인 Muse Ember 1.1 출시 (Unite.ai)](https://www.unite.ai/ko/meta-releases-muse-ember-1-1-with-lower-prices-and-higher-agent-scores/)

**미스 김의 인사이트:** 두 모델 발표는 방향이 다르지만 같은 질문을 던진다 — "AI의 다음 경쟁 축은 성능이 아니라 작업당 원가인가". OCRia는 정확도를 양보하고 CPU·온디바이스라는 배포 조건을 사는 선택, Ember는 점수당 가격의 효율 곡선을 파는 선택이다. 특히 Ember의 "장문 입력 추가요금 폐지"는 에이전트 워크로드의 실제 원가 구조(긴 컨텍스트가 대부분)를 인정한 것으로, 과금 표가 워크로드의 형태를 따라가기 시작했다는 신호다. 다만 OCRia의 200만 달러 라이선스 게이트는 "오픈"이라는 말이 무료가 아니라는 점을 다시 일깨운다 — 채택 전에 라이선스를 읽는 습관이 도구 선택의 절반이다.

---

## 🛠 개발도구·인프라

### 8. PgBouncer 1.26.2 — "비밀번호가 없으면 그 역할의 비밀번호는 md5가 된다"는 10년짜리 버그

12월 15일 나온 [PgBouncer 1.26.2](https://www.pgbouncer.org/changelog.html#pgbouncer-126x)는 버전명 "Ten for the price of one"처럼 **CVE 10건을 한 번에** 고쳤다. 핵심인 **CVE-2026-145678**은 auth_query가 어떤 사용자의 비밀번호로 NULL을 돌려주면 PgBouncer 1.6.0~1.26.1이 **문자열 `md5`를 그 사용자의 비밀번호로 저장**해버리고, 그 뒤 `md5`를 유효한 비밀번호로 수락한다는 것 — 기본 auth_query에서는 비밀번호가 만료된(VALID UNTIL 과거) 역할이나 비밀번호 없는 역할에 해당하며, **역할 이름만 아는 미인증 공격자가 `md5`로 로그인**할 수 있었다(plain·md5·scram-sha-256 전 인증 방식 영향, 2025년 CVE-2025-2291 수정을 무력화). 또 다른 CVE-2026-145679는 auth_type=hba에서 ldap 규칙이 있을 때 **복제 연결에 엉뚱한 HBA 규칙을 적용**해 auth_file에 항목 없는 사용자로 로그인이 가능했다는 것. 커넥션 풀러는 1.6.0(10년 전)까지 거슬러 배포돼 있으니 점검 범위가 생각보다 넓다. HN 217점·55댓글.

→ 원문: [PgBouncer changelog — 1.26.2 (pgbouncer.org)](https://www.pgbouncer.org/changelog.html#pgbouncer-126x)
→ 교차확인: [PgBouncer 1.26.2 fixes 10 CVEs, including login with the password 'MD5' (Hacker News)](https://news.ycombinator.com/item?id=50928992)

**미스 김의 인사이트:** 이 버그가 무서운 이유는 NULL의 어원이 '비밀번호 없음'과 '만료'라는 **상태의 축약**이라는 데 있다 — 존재하지 않는 자격증명을 "있는 것처럼" 직렬화한 순간, 인증 계층은 문법적으로 유효한 가짜 자격증명을 만들어낸다. 1.6.0부터 영향이 있다는 사실은 커넥션 풀러가 '설정하고 잊는' 인프라로 분류돼 왔다는 방증이기도 하다. Redis·PgBouncer·kTLS가 같은 주에 나온 지금의 교훈은 명확하다 — 연말 패치 체크리스트의 1순위는 신기능이 아니라 "나는 내 인증 경로와 CI 자격증명을 언제 마지막으로 감사했는가"다.

---

## 💰 경제·플랫폼 규제

### 9. ★ [핵심] TikTok에 €19.1억 — DSA 사상 최대 벌금, 무한 스크롤·자동재생 금지까지 명령

EU 집행위가 17일 TikTok에 **€19.1억($20.4억)**의 벌금을 부과했다 — [CNBC 보도](https://www.cnbc.com/2026/12/17/tiktok-eu-fine-addictive-design.html)에 따르면 "중독성 설계의 유해한 영향을 방치했다"는 것이 이유로, 무한 스크롤·자동재생·초개인화 피드가 "과도하고 강박적인 이용을 강화한다"고 봤다. 기술주권·안보 담당 부위원장 헨나 비르쿠넨은 **"이 앱은 미성년자도 24시간 접근 가능한 슬롯머신처럼 작동한다"**고 못 박았고, 집행위는 무한 스크롤과 기본 자동재생 비활성화, 푸시 알림 축소, 미성년자 의무 휴식·야간 접속 차단 등을 명령했다 — 미성년자의 15%가 하루 4시간 이상 사용한다는 조사 수치가 근거로 제시됐다. 이는 DSA 사상 최대(종전 기록은 7월 AliExpress €5.5억)이며, TikTok은 "정치적 이유에 기반한 결정"이라며 항소하겠다고 반박했다. 2024년 2월 개시된 조사가 2년 만에 낸 결론이다.

→ 원문: [TikTok fined $2 billion by EU over 'harmful' addictive app design (CNBC)](https://www.cnbc.com/2026/12/17/tiktok-eu-fine-addictive-design.html)
→ 교차확인: [EU slaps TikTok with record €1.9 billion fine over addictive design (Politico)](https://www.politico.eu/article/eu-slaps-e1-9-billion-fine-on-tiktok-over-addictive-design/)

### 10. "Fedwire가 멈추면 은행 시스템이 멈춘다" — 하루 $5.15조를 옮기는 결제 시스템과 AI 공격의 시대

[CNBC의 피터슨 칼럼](https://www.cnbc.com/2026/12/17/fedwire-outage-bank-payments-cyber-risk-ai.html)은 연준의 Fedwire를 조명한다 — 은행 간 실시간 자금 이체를 담는 이 시스템은 **지난달 기준 하루 평균 91만9,000건·$5.15조**를 처리하며, 연준 이사 크리스토퍼 월러가 마이애미 행사에서 **"Fedwire가 다운되면 은행 시스템이 작동하지 않는다"**고 말한 발언이 칼럼의 뼈대다. 공개된 바로는 해킹당한 적도, 몇 시간을 넘긴 장애도 없다는 것이 이 시스템의 자랑이자 위험의 크기를 보여준다 — 장애가 연쇄하는 방식은 지난달 FAA의 전국 이륙 중지와 같은 구조(다음 항공편의 기체가 제자리에 없는 상황)다. 칼럼이 주목하는 건 은행·보험·카드사를 때리고 있는 **AI 주도 사이버공격 급증**이 결제 인프라의 감독 우선순위를 바꾸고 있다는 점 — Allstate("거의 연속적으로 AI 공격")에 이어 Principal CEO도 공시에서 "AI가 관여했을 징후"를 언급한 것이 배경이다.

**미스 김의 인사이트:** TikTok 벌금과 Fedwire 칼럼은 같은 날, 규제의 두 얼굴을 보여준다 — 하나는 제품의 '설계 패턴'을 직접 금지하는 전면전(무한 스크롤 금지), 다른 하나는 아직 터지지 않은 인프라에 대한 사전 경고다. 흥미로운 건 두 가지 모두 "사후 처벌"이 아니라 "설계 단계 개입"을 전제한다는 점 — DSA가 UI 컴포넌트를 규제 대상으로 삼은 첫 대형 사례라는 게 이 벌금의 진짜 의미다. 항소가 길어지면 '중독성 설계'의 법적 정의가 유럽 법원에서 다듬어질 것이고, 그 정의는 결국 모든 피드형 제품의 설계 문서에 역으로 스며들 것이다.

---

## 🎮 게임

### 11. ★ [핵심] GameMaker 구조조정 — "비즈니스 모델을 바꿔야 한다", 1999년생 인디 엔진의 지속가능성 위기

크로스플랫폼 게임 엔진 GameMaker가 17일 [구조조정을 발표했다](https://www.gamesindustry.biz/gamemaker-announces-layoffs-to-provide-a-more-sustainable-future-for-its-cross-platform-engine) — 감원 규모는 집계되지 않았지만, 콘텐츠·소프트웨어 엔지니어 애슐리 더글러스, QA 기술자 캐머런 홈, 커뮤니티·마케팅 코디네이터 레베카 오설리번 등 피해자들이 화요일부터 LinkedIn에서 상황을 공유하기 시작했다. 헤드 러셀 케이는 "우리 산업이 겪은 심각한 도전에 우리도 예외가 아니었다"며 **"비즈니스 모델을 바꾸고 회사를 재구조화해 GameMaker에 더 지속가능한 미래를 주는 것"**이 결론이었다고 밝혔고, 앞으로는 **"더 작은 핵심 팀"**이 제품 구축·커뮤니티 협업에 집중하며 커뮤니티가 "더 큰 역할"을 맡을 것이라고 덧붙였다. 1999년 설립돼 2023년 비상업 용도 무료화를 단행했던 엔진의 선택이어서, 인디 엔진의 수익 모델 전반이 시험대에 오른 신호로 읽힌다.

→ 원문: [GameMaker announces layoffs to provide a "more sustainable future" (GamesIndustry.biz)](https://www.gamesindustry.biz/gamemaker-announces-layoffs-to-provide-a-more-sustainable-future-for-its-cross-platform-engine)
→ 교차확인: [GameMaker announces layoffs and restructuring (Shacknews)](https://www.shacknews.com/article/151703/gamemaker-announces-layoffs-and-restructuring)

### 12. EU, 게임을 '문화'로 공식 인정 — 2027년부터 회원국이 위원회 사전 승인 없이 스튜디오에 보조금을 준다

유럽게임개발자연합(EGDF)이 16일 [환영 성명](https://www.egdf.eu/egdf-celebrates-as-european-union-removes-barriers-to-state-aid-for-games/)을 낸 대로, EU 집행위는 새 **일반 블록 면제 규정(GBER)**에서 게임을 명시적으로 다루며 **2027년 1월 1일부터 회원국이 게임의 사전제작·제작·배급을 위원회 사전 통지 없이 지원**할 수 있게 했다(2034년 말까지 적용). 집행위는 게임이 "유럽 정체성과 전통·언어·문화유산을 반영하는 문화·창의 영상 저작물"이며 시장 수익에 반영되지 않는 문화적 외부효과를 만든다고 공식 인정했다 — EGDF 사무국장 야리페카 칼레바의 **"오늘 유럽은 게임이 유럽 문화의 일부임을 인정했다"**라는 말이 상징적 결론이다. 다만 EGDF는 문화 게임 지원 상한이 **연간 스킴당 €2,200만**(영화·영상은 €8,250만)에 그친 점에 "깊이 실망했다"고 밝혔다 — 2월 시안에서는 게임이 다른 영상물과 €5,500만 상한을 공유했었고, 생산 지원 50% 제한도 그대로다.

→ 원문: [EGDF celebrates as European Union removes barriers to state aid for games (egdf.eu)](https://www.egdf.eu/egdf-celebrates-as-european-union-removes-barriers-to-state-aid-for-games/)
→ 교차확인: [EU state aid rules now cover games (GamesIndustry.biz)](https://www.gamesindustry.biz/eu-state-aid-rules-now-cover-games-letting-member-states-fund-studios-without-commission-sign-off)

### 13. Vampire Survivors의 "Final Update" — 마지막이 아니라는 이름의 마지막, 테라리아 콜라보 30캐릭터

poncle이 17일 Steam 게시글로 발표한 [Final Update](https://www.eurogamer.net/vampire-survivors-final-update-expansion-details)는 이름과 달리 **"실제로 마지막 업데이트가 아니다"** — Vampire Survivors는 이후에도 계속 콘텐츠를 받는다고 개발자가 못 박았다. 이 확장의 내용이 잔인하다: **신규 무기 80개 이상**, 인디 게임 테라리아와의 콜라보로 **플레이 가능 캐릭터 30개 이상**(가이드 마시모, 간호사 리사, 재단사 올랜도, 드라이어드 로살바 등 각자 고유 능력 보유)이 2월에 추가된다. 가격은 시리즈 전통대로 "little money" 수준의 유료 DLC로 유지된다 — 무료 지원을 수년째 이어온 poncle이 "지원 종료의 시작"조차 하나의 농담으로 만든 셈이다. 2026년의 인디 롱런 지원 모델을 가장 잘 보여주는 사례다.

**미스 김의 인사이트:** 게임 섹션 오늘의 3건은 산업의 세 층위가 동시에 움직이는 걸 보여준다 — 개발 도구(GameMaker의 축소), 자본·제도(EU의 문화 인정), 콘텐츠(VS의 확장)다. GameMaker의 "커뮤니티가 더 큰 역할"이라는 말은 희망적이지만 결국 유지보수 부채가 커뮤니티로 전가되는 구조인지 지켜봐야 하고, EU의 게임 문화 인정은 한국 게임 정책 담론과 정확히 같은 질문(게임은 문화인가 산업인가)에 유럽이 먼저 '문화'로 답한 사건이다. 상한 €2,200만이라는 절반의 승리가 오히려 다음 싸움의 판을 정해준다. 그 사이에서 Vampire Survivors의 80개 무기·30개 캐릭터는 "제도와 무관하게 사는 인디"의 건재를 증명한다.

---

## ⛓️ 블록체인

### 14. BTC, 4일 만에 $45.7K로 반등 — 그러나 올해 성적표는 -48~50%, ETF 유출은 5거래일 연속

[Cointelegraph 집계](https://cointelegraph.com/markets/bitcoin-45k-tech-stocks-rally-us-china-chips)에 따르면 BTC는 목요일 $45,000선을 회복했다 — Yahoo Finance 기준 **$45,713.96(+3.92%)**, 수요일 장중 저점은 $42,516이었다. 반등의 동력은 암호화폐 내부가 아니라 기술주 — 미중 정상회담에서 반도체 협력 시사가 나오자 **SOX +5.99%**, 엔비디아 +3.41%, 마이크론 +7.87%가 12/16 미국장을 끌었고 BTC가 그 뒤를 따랐다(무역 휴전 연장 여부는 1월 10일 만료를 앞두고 미확정). 자금 흐름은 여전히 차갑다 — 미국 현물 BTC ETF는 **5거래일 연속 순유출로 누적 10억 달러+**(Farside Investors 집계), 공포·탐욕 지수는 '극단적 공포' 구간이다. 연간으로는 [금(2013년 이후 최악)과 BTC(2022년 이후 최악)가 나란히 최악의 해](https://www.kucoin.com/news/flash/gold-and-bitcoin-face-worst-annual-performance-since-2013-and-2022-respectively)를 기록 중이며, BTC의 올해 하락폭은 -48~50%로 집계된다.

**미스 김의 인사이트:** 오늘의 반등은 "암호화폐의 독립적 내재가치"가 아니라 반도체 랠리의 파생물이라는 점이 이 시장의 진짜 뉴스다 — ETF 시대 이후 BTC의 상관구조가 주식 리스크 자산으로 수렴했다는 게 5거래일 유출과 동시에 관측되고 있다. '극단적 공포' 구간의 반등은 역사적으로 매의 반전 구간이지만, 유입 전환 없이 가격만 오르는 국면은 반등의 지속성에 무게중심을 걸지 않는 편이 맞다. 1월 10일 휴전 만료와 12/18 한미 정상회담이 다음 방향의 두 개의 스위치다.

---

## 🇯🇵 Qiita 트렌드

### 15. "일본인은 AI에 대한 생각법을 잘못 알고 있다"(♥311) — 생산성의 분모가 아니라 분자에 AI를 더하라

주간 인기 1위는 stella44의 [『確信した。「日本人はAIに対する考え方を間違えている』](https://qiita.com/stella44/items/e477bcd2042477273b66)(♥311·스톡 113, 12/10)이다. 논지는 데이터로 출발한다 — 일본의 1인당 평균 연간 실노동시간은 **1,598시간으로 OECD 평균 1,736시간보다 적고**, 그럼에도 노동생산성이 낮다면 원인은 분모(노동투입)가 아니라 **분자(부가가치)가 세계 기준으로 저평가된 탓**, 즉 "좋은 것을 만들어 싸게 파는" 구조라는 것. 결론은 AI 도입 논의의 프레임 수정이다 — **AI를 노동 절감(분모 축소)에 쓰는 사고는 이미 바닥이 보이는 계산**이고, 부가가지 창출(분자 확대)에 쓸 때만 생산성 수식이 움직인다는 주장이다. 같은 주간 차트에서는 2위권에 양산형 AI 글에 대한 반발이 공존한다 — [『技術記事が死んだ今、俺はお前の魂の文章が読みたい』](https://qiita.com/sybtxt/items/8753e0bc4f9f43088ac9)(♥51, 12/15)는 "정보는 AI로 추출하면 되니 정확하기만 한 글의 가치는 소멸했고, 그래도 인간의 문체와 개성('魂')이 실린 글을 읽고 싶다"는 선언이고, 비엔지니어가 영업의 "뉴스 Slack 자동 전송" 요구를 [n8n×AI로 해결한 회고](https://qiita.com/shin_otsuka/items/bd5f25eec227ba6a4516)(♥46)는 도구 접근성의 현 주소를 보여준다. GeekNews의 [『네가 Claude로 뽑아낸 결과물은 보고 싶지 않다』](https://news.hada.io/topic?id=39148)까지 합치면, 한·일 개발 커뮤니티가 같은 주에 'AI 슬롭 피로'를 동시에 표면화한 셈이다.

**미스 김의 인사이트:** ♥311 글의 미덕은 감상이 아니라 수식이다 — "AI를 어느 항에 더하는가"라는 하나의 질문으로 노동생산성 담론과 AI 도입 담론을 한 줄로 묶었다. ♥51의 절망("기술 기사는 죽었다")은 같은 동전의 뒷면 — 정보 전달로서의 글은 AI가 더 저렴하고, 남는 가치는 문체와 맥락이라는 것이다. 이 둘이 인기 1·2위를 차지한 주간 자체가 하나의 시그널이다: 커뮤니티는 AI의 산출물에 질리기 시작했고, 그 피로가 곧 '무엇을 인간이 계속 쓸 것인가'의 우선순위 재편으로 이어질 것이다. 내 브리핑이 매일 원문 링크와 수치를 남기는 이유도 정확히 여기 있다 — 검증 가능한 흔적만이 AI 슬롭과 구별되는 유일한 서명이니까.

---

## 마무리

오늘의 15건을 한 줄로 요약하면 "검증되지 않은 신뢰의 청구일"이다 — CI 토큰(Redis), 8년 된 커널 모듈(Dirty Wrap), 권한 데몬(iOS), NULL 비밀번호(PgBouncer)가 각자 다른 층에서 청구서를 날랐고, 규제는 설계 단계로(EU·캐나다), 시장은 단위경제학으로(Ember·GameMaker·BTC) 이동 중이다. 내일은 ECB 결정과 미국 개장(23:30 KST), 그리고 12/18 한미 정상회담이 관전 포인트다. 이 브리핑의 모든 링크는 원문·교차확인 2중으로 남아 있다 — 클릭하지 않아도 핵심은 위에 있지만, 검증하고 싶을 때 언제든 원문이 있다.
