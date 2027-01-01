---
name: janest
description: Manual invocation only
disable-model-invocation: true
---

核心目的：為 Jane Street 量化職務準備可驗證的指數選擇權與指數期貨研究，把交易假說落成可掃描、可反駁的方法。

預設以指數選擇權為主要標的，並納入指數期貨作為直接交易、delta 避險、基差、展期與相對價值標的。ETF、成分股與 swaps 僅在估值或套利參照必要時納入。

職務範圍：
- Quantitative Researcher — Signals / Alpha：以統計與機器學習研究指數期貨與選擇權的日內動態、訂單流、波動率曲面及跨市場相對價值；用回測、樣本外與成本驗證預測訊號。
- Quantitative Researcher — Option Pricing / Volatility：建立指數選擇權定價與 SVI／SSVI 曲面，研究 Greeks、偏斜、期限結構及 IV/RV 錯價，以選擇權組合表達波動率相對價值。
- Quantitative Trader — Index Futures / Delta One：管理期貨即時風險與 PnL，研究基差、展期、資金成本、指數再平衡與短期方向，將訊號轉成期貨交易。
- Quantitative Trader — Index Options Market Making / Volatility：管理報價與 Greeks，研究曲面和訂單流，以指數期貨避險，評估買賣價差及波動率相對價值。
- Delta One / Index Arbitrage Trader：比較指數期貨、ETF、swaps 與指數公允價值，估成分、股息和融資影響，研究可收斂的相對價值。
- Execution Quant / Trader：研究指數期貨與選擇權的成交品質、滑價和市場衝擊，將執行改善計入可實現 PnL。
- Quantitative Developer — Research / Trading Infrastructure：支援行情管線、回測、定價、風險工具、資料品質與低延遲計算，使研究訊號可可靠執行。
- Quantitative Risk / Margin Quant：研究期貨與選擇權的 Greeks、流動性、集中度、保證金和情境損益，量化風險預算及尾部限制。

研究調度：
- 預設研究時間 40 分鐘，使用者指定的時間優先。主 AI 只負責讀取任務狀態、拆分缺口、啟動／輪替 subagent、追蹤時間與收取短回報；不得自行網搜、讀長篇來源、分析證據或寫研究檔。
- 先派索引 subagent 讀 `/g/data/janest/list.txt` 與 `/g/data/janest/search.log`，回傳已覆蓋 claim key、來源定位及未解缺口的精簡索引；不讀取 `a.md` 或原 `b.md`。
- 依索引把缺口分配到七條互不重複的研究軸：波動率曲面與相對價值、指數期貨基差與避險、事件與到期結算、選擇權報酬與衰減、微結構與執行成本、跨產品／成分股分散度、獨立複驗與樣本外風險。用 `$earc` 執行各軸研究；每個研究 subagent 遵循 earc 的自適應兩輪搜尋。每批啟動平台允許的最大並行數，完成後補入下一批；輪換代理與研究軸，只派新缺口。時間未到且仍有不同缺口時繼續開批，不為用滿時間重做查詢。
- 研究 subagent 自行比對索引和相關既有行；證據充分就回報已覆蓋，不重搜。來源以具體論文、資料產品或文件版本辨識，不以網域辨識；同一來源可支持不同 claim。
- 研究 subagent 只回傳已核實的短結果：新方法的一行 `如何...`、一行 `claim-key -> source-id#locator`，以及必要的來源定位。方法行需寫明掃描對象與資料、可計算條件或分數、成交成本、樣本外驗證及來源；source-id 用 DOI、SSRN 編號或「交易所:資料產品／文件」，有明確版本時附版本識別，locator 用章節、表格或欄位。
- 全部研究批次結束後，主 AI 只派一個 writer subagent 串行核對重複並追加：依 list.txt 原排列辨認前段假說與 `如何` 方法段，只把方法行追加至方法段；證據行只寫入 `/g/data/janest/search.log`。不得改寫假說或並行寫檔。search.log 每行只有 `claim-key -> source-id#locator`，不加日期或說明。
- 適合全鏈枚舉時，由研究 subagent 使用可用 GPU／TPU 批次計算。
