---
name: ubag
description: Manual invocation only
disable-model-invocation: true
---

- 依當下執行環境呼叫 subagent（不指定固定模型，依任務需求自由指派或使用預設）：
- if Claude then 呼叫 Agent 工具
- if Codex then 呼叫 `spawn_agent` 並傳入 `fork_turns: "none"`
- if agy then 呼叫 `swarm` 工具的 `add` 建立 worker，整合完所有回報後呼叫 `kill` 結束全部 worker
