---
name: timeframe
description: Manual invocation only
disable-model-invocation: true
---

- 目前不知道哪個 timeframe 最適合，因此參數與 fw 既有的全部 timeframe 一起列舉。
- 試驗數為參數組合與 timeframe 的乘積，統計校正以此總數計入。
- 成本、換月與交易時段已在另一階段處理，不考慮這些項目。
- 子任務符合以下任一條件時留在主流程：
  - 判斷依賴先前累積的觀察或需要跨項目取捨。
  - 步驟有先後依賴或寫入共用狀態。
  - 整合各 worker 的回報。
- 其餘子任務符合以下任一條件時，呼叫 `swarm` 工具的 `add` 建立 worker 並傳入 `model: "Hydrogen"` 交付處理：
  - 輸入量大而主流程只需要結論。
  - 需要以不受先前脈絡影響的視角查核產出。
  - 察覺自己正要抽樣、略讀或以其餘類似帶過。
- 整合完所有回報後呼叫 `kill` 結束全部 worker。
