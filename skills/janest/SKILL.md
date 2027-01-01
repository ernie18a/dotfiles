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

研究流程：
- 每次先讀 `/g/data/janest/list.txt` 和 `/g/data/janest/search.log`；不讀取 `a.md` 或原 `b.md`。
- 依 list.txt 既有排列辨認內容：前段是交易假說，`如何` 開頭段落是掃描與驗證方法。只在後段追加新方法，不另加標題或假說行。
- 用 `$earc` 搜尋；預設研究時間 40 分鐘，使用者指定的時間優先。每次 earc 兩輪後，若時間尚有餘且仍有未覆蓋問題，就依前輪結果重開循環，輪換代理與搜索方向；不因第一次回報就停止，也不為用滿時間重做相同查詢。
- 每次搜尋前將問題化成穩定的 claim key，先比對 list.txt 與 search.log。已有足夠證據就重用；來源中有尚未檢視的相關段落時先查該處。只有證據不足、互相矛盾或需要獨立驗證時，才對同一問題另找來源。
- 來源以具體論文、資料產品或文件版本辨識，不以網域辨識；同一來源可支持不同方法，不能只因網址相同就刪除不同主張。
- 每個新方法在 list.txt 只佔一行，以「如何」開頭，寫明掃描對象與資料、可計算的數學條件或分數、成交成本及樣本外驗證，並附來源。相同方法不重複追加。全鏈枚舉適用時使用可用 GPU／TPU 批次計算。
- 每有新的已核實證據，在 search.log 追加一行：`claim-key -> source-id#locator`。source-id 使用 DOI、SSRN 編號或「交易所:資料產品／文件」，來源有明確版本時附版本識別；locator 使用章節、表格或欄位。不得加入日期或說明段落。
