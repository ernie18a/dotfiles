---
name: low
description: Manual invocation only
disable-model-invocation: true
---

- 5 小時 token 額度即將用完，不做分析，回覆限極簡狀態。
- if 參數為 `c` then 依序執行所有可直接執行的腳本與背景程序直到完成。
- else 等待進行中背景任務結束，不再交派新任務。
