---
name: os3
description: Manual invocation only
disable-model-invocation: true
---

核心目的：指導主模型將 `/g/data/fwold/port_list.csv` 的未完成策略切塊並輪替派給全新 subagent 忠實轉入 `/g/hedge/of/DATA/strategy/{future,option}/`；主模型只盤點、輪替派工與更新進度，不寫策略碼，全程不詢問使用者，且不執行需特定硬體的平台實測。呼叫本技能視同使用者當輪已呼叫 `deve`（準許建立目標目錄、回寫清單與派 subagent 寫入目標策略檔）。

# 盤點與進度
- 讀取 `/g/data/fwold/port_list.csv`（使用者另指定清單或子集時從其指定），只處理 `status=pending` 的列。
- 確認 `/g/hedge/of/DATA/strategy/future` 與 `/g/hedge/of/DATA/strategy/option` 存在。
- 派工前先讀 `/g/hedge/of/need.md`、`/g/hedge/of/DATA/view.py`、`/g/hedge/of/DATA/kit.py`、`/g/hedge/of/DATA/confs.ini`、`/g/hedge/of/DATA/load/src/known.rs`，核對現有資料鍵；確定 `/g/hedge/of/` 缺資料而無法實作的列直接標 `blocked` 並註明缺少欄位，不派工。
- 每批完成立即回寫 `/g/data/fwold/port_list.csv` 的 `status`（`done` 或 `blocked`）與 `note`，支援中斷續跑。

# Subagent 輪替規則
- 預設每 2 支 `pending` 策略派 1 個全新 subagent（使用者指定批量則從其指定）；一批完成即棄用，不跨批續用同一個 subagent。
- 各 subagent 只寫各自獨立的 `target_path`，可平行派工；一律繼承主模型（`Model="inherit"`），不降級換小模型。
- 嚴禁 subagent 修改 `/g/hedge/of/DATA/` 下的共用檔（`kit.py`、`view.py`、`confs*.ini` 等）；若缺共用計算由 subagent 回報 `BLOCKED`，交主模型處理後重派該項。

# 派工 Prompt

```
先讀 /home/e/.G/dotfiles/skills/deve/SKILL.md 與 /g/hedge/of/need.md 並全程遵守，視同使用者當輪已呼叫 deve（準許寫入本批 2 個 target_path，嚴禁修改任何共用檔）。
讀 /g/hedge/of/DATA/view.py、/g/hedge/of/DATA/kit.py、/g/hedge/of/DATA/score.py，以及本批項目的 source_files（來源位於 /g/data/fwold 與 /g/hedge/fw，多檔以首檔為主、其餘參照）；用到 bar.chain()、bar.opt()、bar.known() 時核對 /g/hedge/of/DATA/load/src/ 實際編碼與單位。
忠實實作 look(bar) -> np.ndarray（與 bar.close 等長、正多負空、固定參數沿用 best_params 或原始預設）：策略端只做純計算，嚴禁自行加入交易成本、滑價、額外濾網、嚴格門檻、手寫停損停利或參數搜尋，也不自建執行緒／行程池；高頻逐棒計算須向量化或以 @kit.njit 實作（週期、出場與成本由 /g/hedge/of/ 平台統一處理，need.md 與平台介面衝突處以 /g/hedge/of/DATA/ 介面為準）。
硬體限制：禁止執行 /g/hedge/of/f.sh、/g/hedge/of/o.sh、cargo build、load、JAX/GPU 或讀取真實歷史資料；僅做純 CPU 輕量驗證（語法與 API 存在性檢查，並以小型記憶體合成假 Bar 實測 look(bar) 確認輸出長度一致、非全常數、截斷前段一致無偷看）。
通過只回 DONE；缺資料、公式無法對應或驗證失敗時，將未完成檔移至 /tmp/ 並只回 BLOCKED: <原因>。
```

# 收尾
- 全部項目處理完後，僅回報 `done` 與 `blocked` 總數及各 `blocked` 原因。
