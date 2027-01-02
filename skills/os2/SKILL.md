---
name: os2
description: Manual invocation only
disable-model-invocation: true
---

- 呼叫本技能視同當輪已呼叫 `deve`；主模型不寫目標代碼、不詢問使用者、不另寫中介規劃檔。
- 每次派工前依對話需求與專案實際檔案（代碼、資料、介面）確認現況與邊界，拆分待執行工作單元。
- 無相依且目標檔不重疊的單元平行派工，其餘依相依順序分批；每個單元派給全新 subagent，繼承主模型並將 reasoning effort 設為 `medium`。
- 派工 prompt 須自包含，直接載明：視同已呼叫 `deve`、遵守 `~/.G/dotfiles/skills/deve/SKILL.md`、任務目的、對話已定決策與必要細節（公式、數值、邊界、介面契約）、參考檔案路徑、僅能修改的目標檔，以及遇衝突即回報而不自行假設。
- subagent 回報衝突時，由主模型修正條件後重派。
