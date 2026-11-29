#!/usr/bin/env bash
# 公共プライバシーポリシーページを GitHub Pages で公開する。
# 前提：Public リポジトリ natsuki-apps-support が本人によって作成済みであること。
#   作成手順（1ステップ）：Safari で https://github.com/new → name: natsuki-apps-support → Public → Create repository
# 使い方：bash publish.sh            （既定: hashimotonatsuki0726-netizen/natsuki-apps-support）
#         OWNER=xxx REPO=yyy bash publish.sh
set -euo pipefail

OWNER="${OWNER:-hashimotonatsuki0726-netizen}"
REPO="${REPO:-natsuki-apps-support}"
DIR="$(cd "$(dirname "$0")" && pwd)"

cd "$DIR"

if ! gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
  echo "NG: $OWNER/$REPO が見つかりません。先に https://github.com/new で Public リポジトリを作成してください。" >&2
  exit 1
fi

# このフォルダだけを独立したリポジトリとして初期化（ワークスペース全体は触らない）
if [ ! -d .git ]; then
  git init -q -b main
fi
printf '.DS_Store\n' > .gitignore
git add -A
if ! git rev-parse HEAD >/dev/null 2>&1; then
  git -c user.name="app-support" -c user.email="noreply@users.noreply.github.com" commit -q -m "Add shared privacy policy for 5 apps"
else
  git -c user.name="app-support" -c user.email="noreply@users.noreply.github.com" commit -q -m "Update shared privacy policy" || echo "（変更なし）"
fi

git remote remove origin >/dev/null 2>&1 || true
git remote add origin "https://github.com/$OWNER/$REPO.git"
git push -u origin main

# GitHub Pages を main / root で有効化（既に有効なら失敗するだけ）
gh api -X POST "repos/$OWNER/$REPO/pages" \
  -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1 \
  || gh api -X PUT "repos/$OWNER/$REPO/pages" \
       -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1 || true

echo "公開URL: https://$OWNER.github.io/$REPO/"
echo "確認: curl -sS -o /dev/null -w '%{http_code}\\n' https://$OWNER.github.io/$REPO/"
