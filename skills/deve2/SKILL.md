---
name: deve2
description: Manual invocation only
disable-model-invocation: true
---

- 預設修改既有腳本時不使用 `~/.G/dotfiles/skills/name/SKILL.md`, 開發全新腳本時使用.
# Plan
- 修改或新增程式碼前，先完整檢查所有受影響的程式碼環節及其串接機制，再開始實作。
- 規劃多項實作需求時，按觸碰同一函式的功能聚合排序，範圍由大至小，確保開發連續性。
- 以最小變更完整解決需求根因。

# Build
- 存在多個具有獨立變更原因的職責，且跨越程序或語言邊界不會引入顯著序列化或顯存搬運瓶頸時，才拆成獨立 executable（stage），由單一主腳本依 DAG 依賴串接；連續共享同一硬體記憶體（如顯存／HBM）的高吞吐計算維持於同一常駐程序內直接傳遞張量。
- 有衍生子程序時，僅從主執行緒衍生，並以 `PR_SET_PDEATHSIG` 確保父程序死亡時子程序收到 SIGKILL，主腳本結束前終止並回收所有子孫程序。
- 明確契約、靜態型別、顯式轉換。
- 採 straight-line programming，假設輸入與狀態符合契約，不寫防禦性判斷或 fallback 分支，異常交由執行期原生報錯中斷；僅核心業務邏輯本身需要時才使用條件分支。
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
- AI 推論僅允許使用 GPU 或 TPU。
- 預設執行環境為 Colab T4、Colab v5e-1 與 RTX 4050，其他加速器依實際硬體能力與可用顯存動態偵測。
- 加速器程式只寫一份，切換執行環境不需修改程式或設定。硬體差異僅限依賴、dtype 與批次大小，於啟動時偵測一次，其他程式碼不判斷硬體。
- 自行撰寫的加速器計算選用同時支援 GPU 與 TPU 的框架；既有模型或套件僅支援 GPU 時沿用其框架，不為 TPU 另寫版本。
- dtype 一律顯式且一致，採用模型官方推論預設值；硬體無原生支援時 bf16 與 fp16 互換，官方未支援替代的 dtype 時改用 fp32。以 batch、pipeline、cache 管理顯存，不量化。
- 計算或資料量形成瓶頸時遵守 `references/85.md`，CPU、RAM、加速器與顯存目標使用率約 `85%`。

# Misc
- 僅執行 static checks、dependency resolution 與 declared-vs-imported consistency。
- 引入中國 AI 平台套件時確認模型下載源，海外環境指定 HuggingFace。
- 若使用 gated HuggingFace 模型，附上該模型同意存取條款的 URL `https://huggingface.co/<org>/<model>`。
- 完成任務後只能回復 `DONE`, 不回復其他資訊, 除非使用者在同一輪有提問 
