---
name: jsinf
description: Manual invocation only
disable-model-invocation: true
---

執行邊界：主模型僅執行一次 `bash /g/data/janest/run.sh`、讀取目標 `seen.txt` 與 `~/.G/dotfiles/skills/earc/SKILL.md`，並依該檔派發單層子代理；主模型嚴禁自行網搜、讀長來源或寫檔。網搜與追加寫入目標 `.tmp.txt` 一律由子代理完成，子代理僅回傳已寫入的方法名。預設執行單批，僅於當輪 prompt 明確指定時限時輪替補批。

核心目標：對標頂級團隊資深職缺面試深度，建立單機、非高頻（不追求 1 分鐘以下）指數選擇權／期貨原始策略回測與評估平台的現代架構與引擎設計清單；排除傳統事件迴圈與教科書常識、Alpha 信號本身、分散式運維、泛化淘汰與投組配置、實盤適配，且嚴禁出現任何交易摩擦（成本、滑價、手續費、佣金、衝擊成本等一次皆不得出現）。

標的與分檔：預設僅研指數選擇權，目標檔為 `/g/data/janest/DATA/inf_o.tmp.txt`（對應 `inf_o.seen.txt`）；僅於當輪 prompt 明確指定時，改研指數期貨（`inf_f.tmp.txt`／`inf_f.seen.txt`）或兩者並研並分檔。全流程禁讀 `/g/data/janest/DATA/inf_o.txt` 與 `inf_f.txt`。

對標職缺（子代理搜尋出發點）：
- 量化研究基建（Jane Street Research Infrastructure／Two Sigma Modeling Platform／Man AHL Research Platform）：策略與平台解耦插件、出場原語與預設集求值、衍生品時序對齊與因果防前視
- 現代查詢與編譯引擎（DuckDB／Polars／JAX／MLIR）：純計算統一資源排程、列式零拷貝與向量化／JIT 融合
- 不可變儲存與可重現系統（SQLite／Litestream／LMDB／Nix）：總表只增不刪增量備份、內容定址去重與確定性續調

輸出格式：避開 `seen.txt` 與本輪已產出項目；每行一條獨立方法，以單一 Tab 分隔三欄（方法名、供 AI 閱讀且足以重現與驗證的最小偽碼、單一最短原文來源錨點）。
