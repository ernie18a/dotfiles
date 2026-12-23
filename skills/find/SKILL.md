---
name: find
description: Manual invocation only
disable-model-invocation: true
---

依使用者需求，從原始檔找出候選策略。使用者不知道關鍵詞，字串由你產生。

原始檔：

- `/g/data/tv26101718708/*.md`，一個檔案是一個策略
- `/g/data/mqcb261049403/mt[45]_*/*/`，一個資料夾是一個策略

## 步驟

1. 統計程式碼引用的外部資料代號：

   ```bash
   rg -oIN -g '*.md' "[\"'][A-Z][A-Z0-9_]{1,15}:[A-Z0-9_.!]{1,25}[\"']" /g/data/tv26101718708/ | tr -d "\"'" | sort | uniq -c | sort -rn | awk '$1>=3'
   ```

2. 把需求拆成條件。「不要什麼」的條件改寫成「改用什麼資料判斷」，先列出資料方向，再列各方向的字串。每個條件一組英文字串，取自該領域實際通用的術語、縮寫，以及上一步的代號。
3. 每組字串各寫成 `/tmp/` 下的一個檔案，一行一個，用 `rg -liwF -f <字串檔>` 搜尋原始檔。每一組都命中的策略才是候選。
4. 候選策略的路徑寫入 `/tmp/` 下的清單檔，一行一個。回報清單檔路徑、候選數量、各組字串。

note, default 行為是不寫入  `/g/hedge/filter/DATA/confs_keyword.ini`
