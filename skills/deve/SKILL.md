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
- Python 程式碼除 PEP 723 metadata 外，不得包含任何註解或 docstring。
- 腳本依賴使用 PEP 723 宣告，不產生 .lock 檔。
- requires-python 設明確上限，以最重依賴的最高支援版本為準。
- 依賴一律採用最新版本。預設來源為 PyPI 官方發布，PyPI 上沒有該套件或最新版落後於官方 GitHub repo 時，改用官方 repo 的 git 依賴並固定到最新 commit。
- 僅在 Cargo 原生 config 無法表達需求時新增 Cargo wrapper script。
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
- 專案第一個 entry script 命名為 `main.py`，shell 命名為 `run.sh`。
- 版本迭代時，內容與其他版本不同的項目沿用前一版的 `<name>`，命名為 `<name><N>`，`<N>` 為版本號，內容相同的項目各版本共用。
- `./OUT/` 的產物對應單一 `./IN/` 檔時沿用該檔名，只改副檔名，版本迭代時一律在名稱後加 `<N>`。
- conf 與 confs 預設使用 `.ini`，語言或工具無法使用時才改用其他格式。

# Machine
- AI 推論僅允許使用 GPU，否則報錯。
- 執行環境只有 Colab T4 與 RTX 4050 兩種，程式以 `"T4" in torch.cuda.get_device_name(0)` 判斷，不處理其他 GPU。
- dtype 一律顯式且一致，Transformers 以 dtype 參數指定。
- 推論採用模型官方推論程式碼的預設 dtype，官方未提供時查證模型卡或原始碼的訓練 dtype。
- dtype：RTX 4050 用官方預設 dtype。T4 用 fp16，官方未支援 fp16 推論時改用 fp32。
- VRAM 上限：T4 為 15GB，RTX 4050 為 6GB，模型、批次與快取的總用量不得超過所在環境上限。
- CPU：並行規模以硬體使用率為目標動態調整，大約打滿到 `85%` 左右即停止擴張，用高階並行原語管理，共享可變狀態降到最低。單一慢工作不得阻擋其他工作送出。
- 記憶體：送出新工作前，以執行中與已完成工作的最大用量估算新工作用量，目前用量加上估算值低於門檻才送出。在每個批次、每輪迴圈處理節點檢查目前用量，超過門檻就依序縮小批次量或延後處理，仍超過上限才放棄當下任務並釋放資源，被延後或放棄的工作待用量回到門檻以下後重新並行送出。
- `torch.jit.load` is deprecated. Please switch to `torch.export`

# Misc
- 僅執行 static checks、dependency resolution 與 declared-vs-imported consistency。
- Python static checks 僅使用 `uvx ruff check --select F` 與 `uvx mypy --ignore-missing-imports`，type check 僅針對專案自身程式碼。
- Python 以 uv pip compile 僅讀 metadata 解析版本，不建置原始碼。PyPI 依賴加 --only-binary :all:，git 依賴只讀取 repo 內 pyproject.toml 的靜態 metadata。
- 引入中國 AI 平台套件時，確認模型下載源；海外環境指定 HuggingFace，例如 `hub="hf"`。
- 若使用 gated HuggingFace 模型，附上該模型同意存取條款的 URL `https://huggingface.co/<org>/<model>`。
- 完成任務後只能回復 `DONE`, 不回復其他資訊
