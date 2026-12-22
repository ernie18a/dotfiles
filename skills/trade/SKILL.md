---
name: trade
description: Manual invocation only
disable-model-invocation: true
---

- 將使用者給的想法或原文寫成 `/g/hedge/fw2/` 的策略；週期、參數範圍與過關判定由平台負責。
- 動手前先讀 `DATA/strategies/src/` 的 `bin/sample.rs`、`roll.rs`、`exit.rs`、`hedge.rs`，以及 `DATA/core/src/` 的 `plan.rs`、`view.rs`、`desk.rs`、`known.rs`。

# 策略
- 一個策略一個檔案：`DATA/strategies/src/bin/<編號>_<名稱>.rs`。名稱依 `~/.G/dotfiles/skills/name/SKILL.md`，編號接續 `DATA/list.csv` 最大者，改寫既有策略時沿用原檔名。
- 除策略檔、`DATA/list.csv` 與 `test.sh` 的 `strategies` 外不修改其他檔案。平台或共用工具缺少必要功能時回報缺少什麼，不在策略內繞過。
- 進場條件與濾網依原文，原文沒寫的不自行增加。
- 每個週期都會執行，不寫死週期。需要日線時用 `view.daily()`，不適用的週期不下單。

# 出場
依序採用第一個可行的方式：
- 原文寫明的出場。
- 怎麼進場就怎麼出場：反向訊號，或進場條件消失。
- `exit.rs` 的選單，將適合此策略的選項全部列入 `pick`。

# 參數
- 原文的數字與其他可調整的數字都宣告為參數，只選 `params!` 的類別，不寫範圍，也不以固定數字或文字選項代替。
- 不同算法、買方或賣方、組合型態以 `pick` 列出。
- 選擇權的買賣方、到期遠近（`days`）與履約價距離（`delta`）都列為參數，買方與賣方各自搭配對應的出場。
- 每個參數都要影響進出場；組數隨參數個數倍增，能由其他參數推得的不另列。

# 資料
- 只用截至當根的資料。外部資料以 `Known` 載入，時間為實際公布時刻，無法確認時取較晚者。
- `length` 可達數萬根，移動計算用 `roll.rs` 或逐根累計，不逐根重掃整段。

# 完成
- 在 `DATA/list.csv` 加一列 `<策略>,testing,<一句話想法>`，內容有逗號時加雙引號。
- 將 `test.sh` 的 `strategies` 改為本次的策略。
- 在 `DATA/` 執行 `cargo clippy --workspace --no-deps`，回測由使用者執行 `./test.sh`。
- 只回覆 `DONE`；有缺少的功能或資料時一併列出。
