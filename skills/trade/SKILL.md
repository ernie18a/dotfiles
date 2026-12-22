---
name: trade
description: Manual invocation only
disable-model-invocation: true
---

- follow skill `$deve`，視同使用者當輪已呼叫。
- 將使用者給的邏輯寫成 `/g/hedge/fw2/` 平台的策略，不增加邏輯中沒有的進場條件與濾網，平台做不到的部分停止並回報。
- 先讀 `need.md`，以及 `DATA/` 的 `strategies/src/bin/sample.rs` 與 `core/src/` 的 `plan.rs`、`view.rs`、`desk.rs`；使用選擇權資料時加讀 `chain.rs` 與 `bar.rs`，使用外部資料時加讀 `known.rs`。
