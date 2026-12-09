#!/usr/bin/env bash
# 把多行文字合併成單行：每行去頭尾空白、略過空行、以一個空白串接，印出並寫回 Windows 剪貼簿
# 用法一：先複製多行文字，再執行 SINGLE（讀剪貼簿）
# 用法二：SINGLE <<'EOF' 貼上文字 EOF（讀 stdin，分隔符加引號才不會展開 ` " $）
# 與 PowerShell 之間以 base64 傳遞，避開 WSL 與 Windows 主控台的編碼轉換
PS=/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe

if [ -t 0 ]; then
  IN=$("$PS" -NoProfile -c '[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes((Get-Clipboard -Raw)))' | tr -d '\r' | base64 -d)
else
  IN=$(cat)
fi

OUT=$(printf '%s\n' "$IN" | awk '{gsub(/^[ \t\r]+|[ \t\r]+$/, "")} NF {printf "%s%s", s, $0; s=" "}')

printf %s "$OUT" | base64 -w0 | "$PS" -NoProfile -c 'Set-Clipboard -Value ([Text.Encoding]::UTF8.GetString([Convert]::FromBase64String([Console]::In.ReadToEnd())))'
printf '\n\n%s\n\n\n' "$OUT"
