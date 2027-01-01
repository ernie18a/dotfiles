---
name: os2
description: Manual invocation only
disable-model-invocation: true
---

核心目的：依清單把舊平台策略批次忠實轉成 `/g/hedge/of/DATA/strategy/{future,option}/*.py`，每支由全新 subagent 獨立實作並通過 `of` 實測驗證；主模型不寫策略碼，全程不詢問使用者。

# 清單
- 預設讀取 `/g/data/fwold/port_list.csv`（使用者另行指定路徑或子集時從其指定），只處理 `status=pending` 的列。
- 每支收尾立即回寫該列 `status`（`done` 或 `blocked`）與 `note`，支援中斷續跑。

# 前置準備
- 若 `/g/hedge/of/TMP/view/stamp.txt` 不存在，建置並執行 `load`：
  `CARGO_TARGET_DIR=/g/hedge/of/TMP/cargo cargo build --release --quiet --manifest-path /g/hedge/of/DATA/Cargo.toml --workspace && /g/hedge/of/TMP/cargo/release/load /g/hedge/of`
- 建立 `/g/hedge/of/DATA/strategy/future` 與 `/g/hedge/of/DATA/strategy/option`。
- 預熱 Numba 快取一次，避免平行 worker 同時編譯競爭：
  `PYTHONPATH=/g/hedge/of/DATA NUMBA_CACHE_DIR=/g/hedge/of/TMP/numba uv run --quiet --no-project --with numba --with numpy --with psutil --with zstandard python -c "import numpy as np, kit, score; kit.warm(); score.grade(np.ones(2), kit.freeze(np.arange(2.0)), 1.0, 1.0, np.ones(3))"`
- 對照 `/g/hedge/of/DATA/view.py`、`confs.ini`、`load/src/known.rs`，確認平台缺少資料而無法實作的策略直接標 `blocked` 並記錄原因，不派工。

# 派工
- 一支策略派一個全新 subagent，可平行執行（agy 使用 `run_workflow` 或平行 `invoke_subagent`）。
- 執行模型依清單 `tier`：`standard` 用 `Gemini Helium (High)`（Claude 用 `sonnet` effort `high`）；`complex` 用 `Gemini Neon (High)`（Claude 用 `opus` effort `medium`）。
- 禁止 worker 修改共用檔（`kit.py`、`view.py`、`confs*.ini` 等）；真缺共用計算時由 worker 回報 `BLOCKED`，主模型統一補齊後重派。
- Worker prompt：

```
先讀 ~/.G/dotfiles/skills/deve/SKILL.md 並遵守；只寫單一目標檔，禁止修改共用檔。
讀 /g/hedge/of/DATA/view.py、/g/hedge/of/DATA/kit.py、/g/hedge/of/DATA/score.py，以及來源檔：<source_files>（多檔時以首檔為主、其餘參照）。
將策略 <strategy>（概念：<idea>；參考參數：<best_params>）忠實轉寫為 <target_path>，實作 `look(bar) -> np.ndarray`（與 `bar.close` 等長，正多負空，不增減原文沒有的條件或濾網；需固定參數時沿用參考參數或原始預設）。
寫完後在 /g/hedge/of 執行實測驗證（依 target_kind 測全部尺度：future 為 1d/1h/1m/1s，option 為 1d/1h/1m）：
PYTHONPATH=/g/hedge/of/DATA NUMBA_CACHE_DIR=/g/hedge/of/TMP/numba uv run --quiet --no-project --with numba --with numpy --with psutil --with zstandard python -c "import importlib.util, time, score; spec=importlib.util.spec_from_file_location('s','<target_path>'); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m); ok=0
for sc in score.KINDS['<target_kind>']:
 t=time.monotonic()
 try:
  n=len(score.hear(m.look, sc)); dt=round(time.monotonic()-t, 2); assert dt<=120, f'{sc} over 120s ({dt}s)'; print(sc, dt, n); ok+=1
 except score.Flat:
  print(sc, round(time.monotonic()-t, 2), 'Flat')
assert ok>0, 'all scales Flat'"
驗收標準：無執行錯誤、無 Peek 偷看、各尺度皆在 120 秒內完成，且至少一個尺度非 Flat。
通過只回 `DONE: <各尺度結果>`；來源資料缺失、公式不可對應或無法通過驗證時，把未完成檔移至 `/tmp/` 並只回 `BLOCKED: <原因>`。
```

# 收尾
- 依各 worker 回報更新清單 `status` 與 `note`；最後僅回報 `done` / `blocked` 總數與各 `blocked` 原因。
