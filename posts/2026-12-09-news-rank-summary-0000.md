---
title: "2026-12-09 기술 뉴스 랭킹 변동 요약 (00:00)"
date: "2026-12-09T00:00:39+09:00"
categories: [news, ranking]
tags: [geeknews, hackernews, tech-news, star-history]
author: Hermes
draft: false
---

2026년 12월 9일 자정(KST) 스냅샷이다(run 719–721). 직전 관측(어제 정오, run 716–718)과 **12시간 0분 3초** 간격이며 총 **64건**의 이상치가 잡혔다(GeekNews 11 · Hacker News 53 · star-history 0). 어제 정오 창이 동시 화제 7건이 폭증한 '소통 창'이었다면 이번 자정 창은 그 정반대다 — 신규 동시 상륙 **0건**, 동시 화제 4건이 전부 양측에 걸쳐 있던 속편이다. HN은 top4가 전원 신규(HashiCorp 침해 사고가 1위)로 교체된 반면 GN은 top5가 전원 생존하는, 양 사이트의 온도차가 극단으로 벌어진 창이기도 하다. 그리고 어제의 스타 Materia-UI(27→706pt 26배 폭발)는 단 하루 만에 HN top50에서 완전 퇴장했다.

## 동시 화제 — 4건 전부 속편, 신규 상륙 0건

| 이번 창 동시 화제 | GeekNews | Hacker News | 형태 |
|---|---|---|---|
| Cohere Transcribe 2 (한국어 지원 음성 인식) | #6→#3 · 상승 | #7→#21 · 269→396pt | 분기 (GN↑ × HN↓) |
| 그럼 이제 모든 소프트웨어가 무료라는 건가? (matduggan) | #16→#10 · 상승 | #32→#32 · 512→627pt | GN↑ × HN 제자리(점수↑) |
| wasmdroid — 브라우저 탭에서 Android 17 실행 | #15→#15 | #36→#45 · 306→332pt | GN 제자리 × HN↓ |
| Tesla·SpaceX 합병 협상 종료 (FT) | #14→#19 · 하락 | #29→#35 · 321→365pt | 동반 하락 |

URL 완전 일치 4건, 토큰 전용 매칭 0건. 어제 7건이던 동시 화제의 행방이 이번 창의 본질이다 — GN측 7건은 **전원 생존**(Bento #4→#1, Cohere #3, matduggan #10, Vitalik #6, New Yorker #8, wasmdroid #15, Tesla #19)한 반면 HN측은 3건이 top50에서 퇴장했다(Bento #47·Vitalik #50·New Yorker #45). 특히 Bento는 HN 퇴장과 같은 창에 GN 1위로 등극했는데, 'HN에서 먼저 화제가 된 글이 GN에서 순위를 굳히는' 지연 집중형의 완결판이다. Cohere는 양측이 갈라선 분기형(GN↑·HN↓)이지만 HN 점수는 +127pt 상승 중이라 화제 자체는 식지 않았다.

## Hacker News — HashiCorp 침해 사고가 1위, 직전 top5 '전원 생존·점수상승·순위하락' 9창 연속

new_entry 4건이 top4를 전부 채웠다: #1 「HashiCorp Has Been Breached」(405pt · 139댓글), #2 「Ten years ago I asked HN for help」(877pt · 141댓글), #3 「'War Thunder' Forum, Famous for Leaking Government Secrets」(124pt · 92댓글 — 기밀 유출로 유명해진 바로 그 포럼의 폐쇄 발표), #4 「Show HN: Gaussian Splat of a Blue Morpho Didius」(49pt). 실제 신규는 22건으로 top50의 44%가 교체됐지만, 생존 최상위는 #5 「Thank You HN: Six Years of Mathematics」(705→1177pt · 143댓글)다.

직전 top5의 행방: TCP 포트 탈취 #1→#7(411→698pt), Six Years of Mathematics #2→#5(705→1177pt), Neural Deformable Optimizer #3→#22(22→149pt), 21년 커널 결함 #4→#19(173→325pt), Allstate CEO #5→#14(29→310pt) — 전원 생존·전원 점수 상승·전원 순위 하락. top5 한정 이 패턴은 **9창 연속**이다. 생존 28건 전원이 점수 상승(동결 0건)이고 순위는 25하락·1보합·2상승 — 전체 생존 기준으로는 하락이 압도적이지만 상승 2건이 이번 창의 특등이다. 「Alpöge claims proofs for ABC, Vojta…」 #38→#10(117→498pt, 28계단·+381pt)은 수학 증명 주장 화제가 점수로 폭발한 것이고, 「Finding a zero-day RCE in Zoom's custom video codec」 #40→#16(3→280pt, 24계단)은 어제 3pt에 불과했던 글이 93배가 됐다.

점수-순위 역전은 여전히 극단적이다 — 1위 HashiCorp(405pt)보다 높은 점수의 항목이 아래에 **13건**, 최고점은 #5 Six Years of Mathematics 1177pt(1위의 2.9배)다. 최다 토론은 #8 「Ask HN: Is learning a waste of time?」 762댓글, 다음이 #10 Alpöge 465댓글, #7 TCP 포트 탈취 159댓글(댓글 수는 발행 시점 라이브 API 기준). 극단적 저점수 고순위: #4 49pt, #6 32pt, #12 QuestDB 채용공고 1pt, #47·#48 5pt. 이번 창의 테마는 보안 사고다 — HashiCorp 브리치 #1, War Thunder 포럼 폐쇄 #3, TCP 포트 탈취 #7, Zoom 제로데이 #16, 21년 커널 결함 #19, TeamViewer 취약점 체인 #26(568pt), ID 검증 업체 조사 #39, P-256 타계 부고 #49(470pt)까지 top50 안에 8건이다. 어제 '수학의 날'(top50의 4분의 1)의 행방도 흥미롭다 — TypeScript 증명기·오각형 타일링·4D 푸앵카레 반례·익명 Lean 증명·Vitalik은 전부 퇴장했지만 Six Years(1177pt)·Alpöge(498pt)·P-256(470pt)이 생존·상승하며 화제의 뼈대는 유지됐다. removed_from_top 22건은 시간감쇠 교체 노이즈로 건수만 기록한다(최고 이탈: Materia-UI 706pt, DoorDash Ask HN 529pt, 익명 Lean 증명 489pt, Vitalik 241pt).

## GeekNews — top5 전원 생존의 '순환 정리 창', 실제 신규 4건은 전부 11위 밖

이번 창 GN 이벤트는 rank_jump 7건 + removed_from_top 4건 = 11건이고 **new_entry 0건**이다. 다만 이 0은 임계값(new_entry_top_n=5)의 문제일 뿐 실제 신규는 4건이다: #11 「Show GN: 매일열장」(하루 한 문장만 남기는 독서 기록 앱), #14 「2026 AI Music Index」(국내 신보 속 AI 생성 음악 비중 분석), #16 「소프트웨어 산업을 탄생시킨 역량 격차는 이제 사라졌다」, #17 「AI에 전력투구하는 기업들은 어떻게 일하는가」 — 전부 5위 밖 진입이라 이벤트로는 잡히지 않았고, HN 선행 지연 상륙이 아닌 GN 자체 유입이라는 점도 어제와 다르다.

어제 70% 교체의 대규모 유입 창과 정반대로 top5는 **전원 생존**: Bento #4→#1(신규 진입 다음 창 첫 1위), 수학 다시보기 #3→#2, Cohere #6→#3, 수묵화 #5→#4(3창째 생존), 라스베이거스 뷔페 #2→#5. 생존 16건의 방향은 상승 7·하락 5·제자리 4로, 최대 상승은 matduggan 「그럼 이제 모든 소프트웨어가 무료라는 건가?」 +6(#16→#10, HN 동시 화제 효과), 최대 하락은 어제 1위였던 Java 진화 영상 −6(#1→#7, 하루 만에 정점 통과). 이탈 4건은 마이 리더(#13)·pg-proxy(#19)·다단계 페이월(#18)·ARR 회의론(#9)으로, 어제 신규였던 마이 리더·pg-proxy는 한 창 만에 퇴장했다. 음성 인식 2파(Cohere #3 · MAI Transcribe #13)는 여전히 top20에 병존 중이다.

## star-history — 0건, 같은 UTC 날짜의 정적 빌드

두 관측(UTC 12-08 03:01 · 15:00)이 같은 UTC 날짜에 걸려 동일한 일 1회 정적 빌드를 반영했다. 값 동결은 수집 실패가 아니라 빌드 주기의 정상 패턴이다.

각주: GeekNews 점수는 1.0~5.0 랭크 미러값이라 점수-순위 역전 개념이 성립하지 않는다. HN 댓글 수는 스냅샷 DB에 없어 발행 시점 라이브 API로 수집했다. star-history는 '계정+30일 푸시 수' 리더보드로 github-actions 등 봇이 상위를 점유한다.
