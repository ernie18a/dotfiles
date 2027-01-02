---
name: os
description: Manual invocation only
disable-model-invocation: true
---

- 主模型只將本次對話收斂的結果寫成專案根目錄的 `os.md`（已存在則用 `os<N>.md`）並派工，不寫代碼、不詢問使用者。
- 寫入前先讀實際檔案核對對話中提到的代碼與資料。
- 讀者是看不到對話的 subagent，寫清目的、已定決策與必要細節（如公式、數值、邊界情況）。
- subagent 繼承主模型並將 reasoning effort 設為 `medium`（Codex 不指定），prompt 要求遵守 `~/.G/dotfiles/skills/deve/SKILL.md` 並依 `<文件絕對路徑>` 實作。
- 若 subagent 回報文件與現況衝突，由主模型修正文件後重派。
