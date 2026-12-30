#!/usr/bin/env bash
# يوقف الملفات الممنوعة قبل ما تترفع. بيفحص الملفات اللي Git ماسكها أو جاهزة للـ commit.
# بيطبع أسماء الملفات بس، مش المفتاح نفسه.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
bad=0

blocked=$(git -c core.quotepath=off ls-files -ci --exclude-standard)
if [ -n "$blocked" ]; then
  echo "ملفات ممنوعة حسب .gitignore:"; echo "$blocked"; bad=1
fi

keys=$(git -c core.quotepath=off grep --cached -lIE \
  -e 'sk-ant-[A-Za-z0-9_-]{20,}' \
  -e 'sk-(proj-)?[A-Za-z0-9_-]{32,}' \
  -e 'gh[pousr]_[A-Za-z0-9]{30,}' \
  -e 'github_pat_[A-Za-z0-9_]{30,}' \
  -e 'AKIA[0-9A-Z]{16}' \
  -e 'AIza[0-9A-Za-z_-]{30,}' \
  -e 'xox[abprs]-[A-Za-z0-9-]{10,}' \
  -e 'BEGIN [A-Z ]*PRIVATE KEY' \
  -e '"(refresh|access|id)_token"[[:space:]]*:[[:space:]]*"[^"]{20,}"')
status=$?
if [ "$status" -gt 1 ]; then echo "الفحص نفسه ما اشتغلش."; exit 2; fi
if [ -n "$keys" ]; then
  echo "ملفات فيها حاجة شكلها مفتاح أو باسورد:"; echo "$keys"; bad=1
fi

if ! grep -qx '@AGENTS.md' CLAUDE.md 2>/dev/null; then
  echo "CLAUDE.md لازم يكون فيه سطر @AGENTS.md"; bad=1
fi
if [ ! -d .claude/skills ]; then
  echo ".claude/skills مش واصل لـ .agents/skills"; bad=1
fi

[ "$bad" -eq 0 ] && echo "تمام، مفيش ملفات ممنوعة."
exit "$bad"
