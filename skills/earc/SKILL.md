---
name: earc
description: Manual invocation only
disable-model-invocation: true
---

- follow skill `$deny`
- 依當下執行環境指定 subagent 模型：
- if Claude then 呼叫 Agent 工具時傳入 `model: "haiku"`
- if Codex then 呼叫 `spawn_agent` 時指定模型 gpt-luna，並傳入 `fork_turns: "none"`
- if agy then 呼叫 `swarm` 工具的 `add` 建立 worker 並傳入 `model: "Hydrogen"`，整合完所有回報後呼叫 `kill` 結束全部 worker
- 共2輪，每輪 1 個 subagent。
- 第一輪由當下模型依完整討論與需求擬定關鍵字。
- 每一輪結束後，當下模型讀取回報，據此調整下一輪的搜索方向，再依方向擬定關鍵字。
- 關鍵字使用最熟悉該主題的群體的母語，不沿用對話語言。
- 交派給 subagent 的 prompt 必須附上關鍵字。
