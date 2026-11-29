#!/usr/bin/env bash
# 一步建仓 + push + 开 GitHub Pages。
# 用法（Git Bash，在本目录或 repo 目录跑）:
#   bash push.sh <你的GitHub用户名> <你的GitHub令牌PAT>
# 令牌只在本次运行用：会存进命令、不进 git；push 完自动从 remote 里去掉令牌。
# PAT 需要的权限: repo（建仓库/推送）; 建公开仓 Pages 默认开启。
set -e
OWNER="$1"; TOKEN="$2"; REPO="qiangdan"
[ -z "$OWNER" ] || [ -z "$TOKEN" ] && { echo "用法: bash push.sh <用户> <令牌>"; exit 1; }
cd "$(dirname "$0")"

git init -q 2>/dev/null || true
git config user.name "$OWNER"
git config user.email "$OWNER@users.noreply.github.com"
git add -A
git commit -q -m "抢单助手：官网 + 图标 + SVG + smali 源码 + APK（基于原版 com.dsh.qiang 改版）"

# 建远程仓（已存在则忽略）
curl -fsS -X POST -H "Authorization: token $TOKEN" -H "Accept: application/vnd.github+json" \
  -d "{\"name\":\"$REPO\",\"private\":false,\"auto_init\":false}" \
  https://api.github.com/user/repos >/dev/null 2>&1 || true

git remote remove origin 2>/dev/null || true
git remote add origin "https://x-access-token:$TOKEN@github.com/$OWNER/$REPO.git"
git branch -M main
git push -u origin main

# push 完把令牌从 remote URL 里去掉，避免写进 .git/config
git remote set-url origin "https://github.com/$OWNER/$REPO.git"

# 开 Pages（main / docs）
curl -fsS -X POST -H "Authorization: token $TOKEN" -H "Accept: application/vnd.github+json" \
  -d "{\"source\":{\"branch\":\"main\",\"path\":\"/docs\"}}" \
  "https://api.github.com/repos/$OWNER/$REPO/pages" >/dev/null 2>&1 || true

echo "----------------------------------------"
echo "完成。官网: https://$OWNER.github.io/$REPO/"
echo "仓库:   https://github.com/$OWNER/$REPO"
echo "提醒: 把全局占位 OWNER 替换成 $OWNER（README.md 和 docs/index.html 各一处）。"
