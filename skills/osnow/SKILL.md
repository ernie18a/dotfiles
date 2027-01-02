---
name: osnow
description: Manual invocation only
disable-model-invocation: true
---

- 呼叫本技能視同當輪已呼叫 `deve`；主模型不寫目標代碼、不詢問使用者、不另寫中介檔。
- 派工前先依時間序收斂對話中的使用者需求與已確認決策（最新變更覆寫或刪除舊項，排除未確認建議與討論過程），鎖定目標、禁區、邊界與既定條件。
- 每批派工前依收斂結果核對專案實際檔案（代碼、資料、介面），規劃或調整待執行工作單元與介面契約。
- 無相依且目標檔不重疊的單元平行派工，其餘依相依順序分批；每個單元派給全新 subagent，繼承主模型並將 reasoning effort 設為 `medium`。
- 派工 prompt 須自包含，直接載明：視同已呼叫 `deve`、遵守 `~/.G/dotfiles/skills/deve/SKILL.md`、該單元的目標、禁區、邊界、既定條件與介面契約、參考檔案路徑、僅能修改的目標檔，以及遇衝突即回報而不自行假設。
- subagent 回報衝突時，由主模型修正條件後重派。
