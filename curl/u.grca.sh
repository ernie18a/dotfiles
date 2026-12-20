#!/usr/bin/env bash
# 將 ~/.G 下每個 repo 強制同步至遠端目前分支並清理；e 執行時同時更新 n o，其他使用者只更新自己
# 用法：bash u.grca.sh（非 root 時自動以 sudo 重新執行，以 SUDO_USER 判斷呼叫者）
# 每個子程序以 PR_SET_PDEATHSIG 綁定父程序，主腳本死亡時一併被 SIGKILL
[ "$EUID" -eq 0 ] || exec sudo bash "$0"
trap 'kill 0' INT TERM

SYNC='cd ~/.G || exit 1
for R in */; do
  (cd "$R" && git fetch -p && git reset --hard "origin/$(git rev-parse --abbrev-ref HEAD)" && git clean -fd && git gc -q) >/dev/null &
done
wait'

USERS=$SUDO_USER
[ "$USERS" = e ] && USERS="e n o"

for u in $USERS; do
  setpriv --reuid "$u" --regid "$u" --init-groups --reset-env --pdeathsig KILL bash -c "$SYNC" &
done
wait
