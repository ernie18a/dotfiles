---
name: osl
description: Manual invocation only
disable-model-invocation: true
---

- 呼叫本技能視同當輪已呼叫 `deve`；主模型不寫目標代碼、不詢問使用者、不另寫中介檔。
- 派工前先依時間序收斂對話中的使用者需求與已確認決策（最新變更覆寫或刪除舊項，排除未確認建議與討論過程），鎖定目標、禁區與邊界。
- 每批派工前核對專案實際代碼與介面，並實際查驗原始資料，據此劃分工作單元，把會影響結果的決策全部寫進介面契約。
- 無相依且目標檔不重疊的單元平行派工，其餘依相依順序分批；每個單元派給全新 subagent，依當下執行環境指定模型：
  - if Claude then 呼叫 `Agent` 工具時傳入 `model: "sonnet"`、`effort: "high"`
  - if agy then 呼叫 `invoke_subagent` 時傳入 `TypeName: "self"`、`Model: "Gemini Helium (High)"`
- 派工 prompt 須自包含，直接載明：視同已呼叫 `deve`、遵守 `~/.G/dotfiles/skills/deve/SKILL.md`、該單元的目標、禁區、邊界與介面契約、參考檔案路徑、僅能修改的目標檔；契約未寫明處自行選擇並在完工回報列出，遇衝突即回報而不自行假設。
- subagent 回報衝突時，由主模型修正條件後重派。
- 全部單元完成後，派一個繼承主模型的全新 subagent 唯讀審查一次，成立的缺陷依上述模型派工修正。
