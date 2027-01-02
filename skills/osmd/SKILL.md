---
name: osmd
description: Manual invocation only
disable-model-invocation: true
---

- 呼叫本技能視同當輪已呼叫 `deve`；主模型不寫目標代碼、不詢問使用者。
- 派工前先讀實際檔案核對代碼、資料與介面；有未落檔的對話決策或實作規劃時，依 `~/.G/dotfiles/skills/deve/SKILL.md` 寫成專案根目錄的 `os.md`（已存在則用 `os<N>.md`），對看不到對話的 subagent 寫清目的、已定決策與必要細節（公式、數值、邊界情況）。
- 分批任務每批派給全新 subagent，目標檔互不重疊時平行派工；有進度檔時每批完成立即回寫狀態。
- subagent 一律繼承主模型、僅將 reasoning effort 設為 `medium`；派工 prompt 載明視同已呼叫 `deve`、遵守 `~/.G/dotfiles/skills/deve/SKILL.md`、依規格檔或 `<os.md 絕對路徑>` 實作，並只寫分配到的目標檔。
- 若 subagent 回報規格與現況衝突，由主模型修正後重派。
