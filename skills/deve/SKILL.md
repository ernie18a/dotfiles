---
name: deve
description: Manual invocation only
disable-model-invocation: true
---

- 預設修改既有腳本時不使用 `~/.G/dotfiles/skills/name/SKILL.md`, 開發全新腳本時使用.
# Plan
- 修改或新增程式碼前，先完整檢查所有受影響的程式碼環節及其串接機制，再開始實作。
- 規劃多項實作需求時，按觸碰同一函式的功能聚合排序，範圍由大至小，確保開發連續性。
- 以最小變更完整解決需求根因。

# Build
- 將具有獨立變更原因的職責拆成獨立 executable（stage）；每個 stage 須可獨立執行、測試或替換，並僅透過 stdin/stdout/file/pipe 與其他 stage 協作，組合成 pipeline。再透過執行單一主要腳本呼叫其他腳本.
- 主腳本無論正常結束、拋出例外、收到中斷訊號或被 SIGKILL 強制終止，都不得殘留孤兒或僵屍程序。每個程序只能從主執行緒衍生子程序，並須以 `PR_SET_PDEATHSIG` 讓子程序在父程序死亡時收到 SIGKILL，主腳本結束前須終止並回收其衍生的所有子孫程序。
- 明確契約、靜態型別、顯式轉換。
- 使用 fail fast、straight-line programming。處理多個項目時，某一項出錯就回報錯誤並跳過該項，該項不寫入 `./OUT/`，繼續處理下一項。
- no presence-check
- 預設不使用 Options、Optional Arguments 或 Flags。
- 依專案使用語言遵守對應參考檔：Python 讀 `references/py.md`，Rust 讀 `references/rs.md`。
- 預設隱藏所有 stdout, 除非使用者要求

# Places
- `./` 頂層只放以下項目，工具無法變更位置的項目例外
  - entry script：使用者直接執行的腳本
  - `./DATA/`：被 entry script 觸發的腳本與多個腳本共用的模組
  - `./DATA/confs*`：裡面的設定到, 不是使用者主動提到的 parameter
  - `./conf*`：外面的設定檔, 存放使用者有提到而且需要 user 頻繁切換的 parameter
  - `./IN/`：user 手動提供提供的檔案的存放位置，非永久保存區, 腳本存取時不針對檔案名稱  
  - `./TMP/`：本專案代碼產生、能重複產生但不是使用者需要的最終檔案，包含中間檔、以 atomic replace 切換至 `./OUT/` 的檔案、非業務代碼暫存檔與輕量級測試暫存檔。工具預設寫入專案目錄的快取一律以參數指定至此。
  - `./OUT/`：user 要求的檔案，也是判斷項目是否已完成的唯一依據。每個檔案產生完立即移入。
- 跨專案共用的套件、模型與編譯快取一律留在 `~/.cache`，不以參數或環境變數改指至 `./TMP/`。

# 命名原則
- 專案第一個 entry script 命名為 `main.<ext>`，shell 命名為 `run.sh`。
- 版本迭代時，內容與其他版本不同的項目沿用前一版的 `<name>`，命名為 `<name><N>`，`<N>` 為版本號，內容相同的項目各版本共用。
- `./OUT/` 的產物對應單一 `./IN/` 檔時沿用該檔名，只改副檔名，版本迭代時一律在名稱後加 `<N>`。
- conf 與 confs 預設使用 `.ini`，語言或工具無法使用時才改用其他格式。

# Machine
- AI 推論僅允許使用 GPU，否則報錯。
- 預設執行環境為 Colab T4 與 RTX 4050，其他 GPU 依實際硬體能力與可用 VRAM 動態偵測。
- dtype 一律顯式且一致，優先採用模型官方推論預設值，官方未提供時查證模型卡或原始碼訓練 dtype。不支援 bf16 的 GPU 如 T4 改用 fp16，官方未支援 fp16 推論時改用 fp32。
- 計算或資料量形成瓶頸時遵守 `references/85.md`，CPU、RAM、GPU 與 VRAM 目標使用率約 `85%`，預設 VRAM 總用量上限為 T4 15GB 與 RTX 4050 6GB，其他 GPU 依實測總量計算。

# Misc
- 僅執行 static checks、dependency resolution 與 declared-vs-imported consistency。
- 引入中國 AI 平台套件時確認模型下載源，海外環境指定 HuggingFace。
- 若使用 gated HuggingFace 模型，附上該模型同意存取條款的 URL `https://huggingface.co/<org>/<model>`。
- 完成任務後只能回復 `DONE`, 不回復其他資訊
