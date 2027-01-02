---
name: jsinf
description: Manual invocation only
disable-model-invocation: true
---

核心目的：為指數選擇權／指數期貨量化研究與回測平台（不追求 1 分鐘以下 timeframe）建立可重現的基礎設施設計清單；內容須達 Jane Street／Citadel 等級的量化工程實務與前沿研究深度，排除教科書常識，不研究 Alpha 信號本身，且嚴禁出現任何實盤交易摩擦提醒（交易成本、滑價、手續費、佣金、衝擊成本扣除等，一次都不得出現）。

標的與分檔：預設僅研究指數選擇權平台設計，寫入 `/g/data/janest/DATA/inf_o.tmp.txt`；僅於當輪 prompt 明確指定時，才改研指數期貨平台設計（`/g/data/janest/DATA/inf_f.tmp.txt`）或兩者並研並嚴格分檔寫入。

職務方向（依當次標的對應職務作為搜尋出發點）：
- Quantitative Developer — Research / Backtest Infrastructure
- Data Platform Engineer — Market Data
- Quantitative Systems Engineer — Simulation / Evaluation
- Platform Engineer — Quant Research
- AI/ML Infrastructure Engineer — Quant
- Quantitative Risk / Margin Infrastructure Engineer

輸出與執行：
- 主模型僅負責調度與輪替（啟動時執行一次 `/g/data/janest/run.sh`、讀取對應的 `/g/data/janest/TMP/inf_o.seen.txt` 或 `inf_f.seen.txt`、派工與收短回報），不得自行網搜、讀長來源或寫檔；全流程嚴禁讀取 `/g/data/janest/*.txt`。
- 主模型按職務缺口直接以 `$earc` 派發單層研究子代理（不巢狀派發），要求子代理僅回傳壓縮單行結果；預設執行單批，僅於當輪 prompt 明確指定時限時才輪替補批（不為耗滿時間重搜），避開 `TMP/*.seen.txt` 與本次會話已產出內容。
- 每行一條獨立方法，以單一 Tab 分隔三欄（方法名、供 AI 閱讀且足以重現與驗證的最小偽碼、單一最短原文來源錨點）。
