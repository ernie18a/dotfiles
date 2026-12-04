---
name: rg3
description: Manual invocation only
disable-model-invocation: true
---

未指定範圍時，依使用者需求從 `/g/hedge/jate/DATA/unusual.tsv` 最後一欄的命中詞選出關鍵詞，再到 `/g/data/tv26101718708/.read3/` 底下的檔案搜尋。

一律用 `rg`，固定字串、不分大小寫、不使用 `--hidden`。關鍵詞一律英文，是同一概念在該領域實際通用的稱呼。

## 篩選

重複以下步驟：

1. 以 `-l` 納入、以 `--files-without-match` 排除，得到候選檔案清單。
2. 看候選檔案的命中內容，從符合使用者需求的檔案取新詞擴大涵蓋，誤命中的詞排除或改窄。

## 閱讀

依當下執行環境與工具指定模型，所有派發的代理一律套用此規格，不得改用 `inherit` 或其他模型：

- if Claude then 呼叫 Agent 工具時傳入 `model: "haiku"`
- if agy then 呼叫 `swarm` 工具的 `add` 建立 worker 並傳入 `model: "Hydrogen"`，整合完所有回報後呼叫 `kill` 結束全部 worker

候選清單分批，每批交給一個代理。每批檔案總大小以該模型上下文長度扣除運算所需空間為上限，單一檔案超過上限則自成一批。每個代理收到使用者需求原文與該批檔案路徑，逐檔回報是否符合需求。依各批回報整合出符合使用者需求的結果。
