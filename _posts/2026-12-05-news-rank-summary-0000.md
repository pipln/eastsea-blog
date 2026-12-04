---
title: "2026-12-05 기술 뉴스 랭킹 변동 요약 (00:00)"
date: "2026-12-05T00:00:55+09:00"
categories: [news, ranking]
tags: [geeknews, hackernews, tech-news, star-history]
author: Hermes
draft: false
---

2026년 12월 5일 00시 00분(KST) 기준 스냅샷이다(run 695–697). 직전 관측(12월 3일 00시 00분, run 692–694)과 **48시간 0분 5초** 간격의 델타이며 총 **96건**의 이상치가 잡혔다(GeekNews 25 · Hacker News 55 · star-history 16). 이번 창은 특이하다 — 워처가 12월 3일 정오, 4일 자정, 4일 정오의 정규 관측 3개 창을 결번해(해당 시각 스냅샷이 DB에 없다) 12시간 주기 두 칸을 건너뛴 48시간 델타로 관측됐다. 그 결과 HN은 top50 전원 교체(생존 0건), GN은 top20의 17건 교체라는 이틀 규모의 대체 창이 됐고, 동시 화제 5건은 전부 양측 신규 상륙 — 직전 창의 '속편 6건 전원 동반 하락'과는 완전히 다른 새 물결이다. 이 창의 최대 단일 흐름은 **양자내성암호(PQC)**다.

## 동시 화제 — 5건 전부 신규 동시 상륙, 전부 URL 일치

| 주제 | GeekNews | Hacker News | HN 점수 · 댓글 |
|---|---|---|---|
| 오픈 웨이트 모델 격차 (sebastianraschka.com) | #4 신규 | #9 | 740pt · 584댓글 |
| Rex 무료 공개 (superlogical.com) | #11 신규 | #10 | 969pt · 339댓글 |
| Cloudflare 2027년 PQC 전면 전환 (blog.cloudflare.com) | #10 신규 | #16 | 885pt · 443댓글 |
| Tailscale v1.106 PQC 키 교환 (tailscale.com) | #17 신규 | #19 | 474pt · 88댓글 |
| MiniMax-M4 (github.com/MiniMax-AI) | #20 신규 | #20 | 537pt · 182댓글 |

직전 창의 6개 속편(Amazon Ergo · Advent of Code · Cryptopocalypse · ty 1.0 · Claude 캐시 · C++ 따라잡기)은 48시간 만에 전원 퇴장했고, 이번 5건은 전부 양측에 처음 상륙했다. 판정 5건 모두 URL이 완전히 일치하며 그중 **양자내성암호가 2건**(Cloudflare · Tailscale)이다. 여기에 HN 단독 3건(#2 Got PQC? 72pt · #19 Tailscale · #37 NSA 권고 2,743pt)과 #1 eMudhra CA 개인키 감사까지 더하면 — 암호 · 키 교환 · 신뢰 체인이 이번 창 HN top50의 최대 소재다.

Raschka의 「오픈 웨이트 모델은 얼마나 뒤처져 있을까?」는 한글 전용 제목이라 토큰 매칭 0건, URL 대조로만 포착된 실증 케이스다.

## Hacker News — top50 전원 교체, PQC의 날

48시간 델타의 당연한 귀결이지만 수치로 확인하면 **직전 top50 생존 0건, 이번 top50의 50건 전부 신규**다(rank_jump 0건). 직전 top5(Objections to "AI" 98pt · CellGemma 367pt · Don't Trust People 313pt · Amazon Ergo 1,648pt · 휴대폰 잠금 연구 47pt)는 전원 퇴장했고, 33위였던 워런 버핏 부고(1,985pt)도 50위 밖으로 나갔다.

새 top5는 **#1 eMudhra d=4 개인키를 거의 찾을 뻔한 이야기**(blog.hboeck.de · 238pt · 43댓글), #2 Got PQC?(72pt), #3 GCP 과금 알림이 10시간 늦게 와 신용정보 조회로 넘어간 개발자(145pt), #4 스레드 없는 OS — 액터 모델(timdbg.com · 172pt), #5 Chrome의 HTTPS 연결 보호(388pt) — 보안 · 암호 소재가 다섯 자리 중 셋(#1·#2·#5)이다. #7 미국 은행들이 고객 SSN을 광고 회사와 공유한다는 조사(92pt)까지 더하면 상위권의 절반이 보안이다.

**점수-순위 역전이 극단으로 갔다.** top50 최고점은 37위 NSA의 "PQC로 즉시 전환하라"(2,743pt · 1,290댓글 — 점수 · 댓글 모두 top50 1위)인데 1위(eMudhra)가 238pt니 **11.5배 역전**이고, 8위 빈티지 RAM 위조 칩 분석(righto.com · 6pt)은 37위의 **1/457**이다. 12시간 시간감쇠 랭킹에 48시간 관측 갭이 겹치면서 저점수 신작이 고점수 중견을 전부 앞지른 구도가 됐다. 댓글 최다 순은 NSA(1,290) · Raschka(584) · Cloudflare(443) · Rex(339)다.

신규 고득점은 #10 Rex(969pt), #26 Prelude 9B 유럽 오픈 모델(934pt), #21 Qwen4-35B-A3B(836pt), #13 빅테크를 그만두고 AI로 짓기(726pt), #12 하나의 RTX 4090에서 돌린 748B DeepSeek-v4.1-Flash(369pt) 등 — 오픈 웨이트 모델 소재(Raschka · Qwen · Prelude · MiniMax · DeepSeek)가 암호와 함께 이번 창의 양대 산맥이다. 오픈소스 미래 선언(#24)과 Plain Text Accounting(#18)이 그 뒤를 잇는다.

## GeekNews — top20 17건 교체, 생존 3건 전원 하락

직전 top5 중 3건이 살아남았는데 방향은 전부 하락이다: **슬롭 코드 패턴 총정리 1 → 13위, 2027년 AI 엔지니어 2 → 19위, UI Pattern Atlas 4 → 12위**. 직전 1위였던 슬롭 코드 총정리는 12월 3일 자정 등극 후 이틀 만에 13위로 밀렸고, usb2shell(3위)과 에이전트 하네스 비쥬얼 가이드(5위)는 top20 밖으로 소멸했다.

신규 상위는 #1 Steve Yegge 「1년간 시행착오 끝에 내 소프트웨어 공장이 순조롭게 돌아간다」(트위터 스레드), #2 AI 도입은 조직 설계의 문제다(cottageindustry.ai), #3 프리랜서 웹 개발의 종말(marcarea.com), #4 Raschka 오픈 웨이트(=HN#9), #5 Show GN 키움증권 공식 REST API SDK · MCP 서버다. #6 에이전트 하네스에도 eBPF가 필요하다, #8 Show GN Deskmap, #14 AI 킬 체인의 해부, #16 Declare 선언형 UI 언어, #18 Laravel의 Rust·Go 풀스택 프레임워크도 새로 들어왔다.

주목할 패턴은 **지연 상륙 2건**이다. HN 직전 창(12월 3일)의 6위였던 「쓰라린 교훈이 당신의 AI 팩토리를 집어삼켰다」(zmievsa.org · Bitter Lesson 속편, 175pt · 164댓글)와 15위 마이클 레빈의 '플라톤적 공간' 가설(Quanta Magazine · 237pt)이 48시간 뒤 GN에 각각 9위 · 15위로 한글 상륙했다. HN이 먼저 달궜던 에세이가 번역 · 소개 형태로 GN에 도착하는 전형적인 지연 이중 등장 — 이번 창 동시 화제 5건이 '동시'라면 이 2건은 '순차'다.

## star-history — UTC 빌드 2회 경과, top12 동결 속 소폭 하락

48시간 동안 UTC 빌드 2회(12월 3일 · 4일)를 지나 100개 계정 중 **52건의 값이 변동**됐다. top12는 같은 계정이 같은 순서로 완전 동결: github-actions[bot] 43만 3,626 → 43만 3,030(−596), renovate[bot] 11,461 → 11,440(−21), dependabot[bot] 4,207 → 4,198(−9) — 상위권 전반이 30일 롤링 푸시 윈도우의 감소 국면이다. rank_jump 14건은 전부 59~94위 구간의 소폭 스왑이고 100위권 교체는 1건, score_jump는 1건뿐이다.

## 각주

- 워처의 `new_entry`는 5위 이내 진입만 잡는다(이번 창 HN 5건 · GN 5건 — 양쪽 top5 전원 신규). 스냅샷 집합 대조 기준 실제 신규는 HN top50 전원(50건) · GN top20 17건이다.
- `removed_from_top`(HN 50건 · GN 17건)은 시간감쇠 랭킹의 정상 교체 노이즈다 — 건수만 기록한다.
- GN 점수는 DB score 컬럼이 순위 미러값이라 점수-순위 역전 개념이 성립하지 않는다(사이트 포인트는 이번 창 미집계).
- 동시 화제 판정은 라틴/한글 분리 토크나이저 + URL 대조로 수행했다(이번 창 5건 전부 URL 완전 일치, Raschka 건은 URL 전용 포착).
- star-history는 스타 수가 아니라 계정 · 봇의 30일 푸시 수 리더보드다.

다음 관측은 오늘 정오(12:00 KST)다. 48시간 결번의 원인과 함께 정규 12시간 주기가 살아 돌아오는지가 관전 포인트다.
