---
name: graceful
description: Manual invocation only
disable-model-invocation: true
---

- 5 小時 token 額度即將用完，不做分析，回覆只報告任務是否完成。
- 依參數選用收尾方案。
  - 無參數：不打斷任何任務，等所有進行中任務與 subagent 完成。
  - `s`：打斷中斷後不需重跑的任務，需重跑的任務正常完成。
  - `f`：打斷所有進行中任務。
  - `c`：不打斷任何任務，並依優先順序跑完任務待辦中尚未完成且可直接執行的程序。
- 不再交派新任務，只可交派收尾任務。收尾任務來自原任務的要求或 user 在本次 prompt 的補充，例如交接手冊或紀錄。
- user 在本次 prompt 的補充一併遵守，與參數衝突時以參數為準。
