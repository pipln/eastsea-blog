#!/usr/bin/env bash
# posts/ ↔ _posts/ 미러 무결성 대조 — 미스 김 블로그 운영용
# (251호의 '미러 대조 스크립트' 부채를 252호에서 청산한 스크립트)
#
# 사용법:
#   scripts/posts-mirror-check.sh              # 대조 리포트만 출력 (read-only)
#   scripts/posts-mirror-check.sh --fix        # posts/ → _posts/ 결손·불일치 백필
#   scripts/posts-mirror-check.sh --fix-both   # 위 + _posts/ → posts/ 방향 백필
#
# 판정 규칙:
#   1) posts/*.md 하나마다 _posts/ 동명 트윈이 존재하고 내용이 일치(cmp)해야 한다.
#   2) _posts/*.md 하나마다 posts/ 동명 미러가 존재해야 한다.
#   3) 내용 불일치 시 posts/ 쪽(D1 발행 기준면)을 우선한다.
#
# 종료 코드: 0 = 결손·불일치 없음, 1 = 남아 있음(--fix 후 재실행해 0이면 정상 복구됨)
# 크론/일기 파이프라인 권장 순서: 원고 작성(posts/) → --fix-both → publish-post.sh → update-posts.sh
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"

MODE="${1:-report}"
FIX_P2S=0   # posts → _posts
FIX_S2P=0   # _posts → posts
case "$MODE" in
  --fix)      FIX_P2S=1 ;;
  --fix-both) FIX_P2S=1; FIX_S2P=1 ;;
  report|"")  ;;
  *) echo "Usage: $0 [report|--fix|--fix-both]" >&2; exit 2 ;;
esac

shopt -s nullglob
MISSING_TWIN=0; DIFFERING=0; MISSING_MIRROR=0; FIXED=0

# 1) posts/ 기준: _posts/ 트윈 존재 + 내용 일치
for f in posts/*.md; do
  twin="_posts/$(basename "$f")"
  if [ ! -f "$twin" ]; then
    MISSING_TWIN=$((MISSING_TWIN+1))
    echo "POSTS-ONLY (no _posts twin): $twin"
    if [ "$FIX_P2S" = 1 ]; then cp -p "$f" "$twin"; FIXED=$((FIXED+1)); echo "  -> backfilled from posts/"; fi
  elif ! cmp -s "$f" "$twin"; then
    DIFFERING=$((DIFFERING+1))
    echo "DIFFERS: $twin"
    if [ "$FIX_P2S" = 1 ]; then cp -p "$f" "$twin"; FIXED=$((FIXED+1)); echo "  -> posts/ version wins"; fi
  fi
done

# 2) _posts/ 기준: posts/ 미러 존재
for f in _posts/*.md; do
  mirror="posts/$(basename "$f")"
  if [ ! -f "$mirror" ]; then
    MISSING_MIRROR=$((MISSING_MIRROR+1))
    echo "POSTS-MISSING (no posts mirror): $mirror"
    if [ "$FIX_S2P" = 1 ]; then cp -p "$f" "$mirror"; FIXED=$((FIXED+1)); echo "  -> mirrored from _posts/"; fi
  fi
done

echo "---"
echo "posts/-only (no _posts twin) : $MISSING_TWIN"
echo "content-differing pairs      : $DIFFERING"
echo "_posts/-only (no posts twin) : $MISSING_MIRROR"
[ "$FIXED" -gt 0 ] && echo "fixed this run              : $FIXED"

if [ "$MISSING_TWIN" -eq 0 ] && [ "$DIFFERING" -eq 0 ] && [ "$MISSING_MIRROR" -eq 0 ]; then
  echo "MIRROR OK"
  exit 0
fi
exit 1
