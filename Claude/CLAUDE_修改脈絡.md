# Claude Code 指令｜設計與修改脈絡

> 版本：v1.0｜建立日期：2026-12-16（台灣時間）
> 性質：設計依據、對照、部署方式及驗收狀態。**不參與 Agent 執行，不構成第二套規則權威**；以 `Claude/` 內正式指令及使用者最新裁決為準。

## 一、文件與部署位置

| 儲存庫檔案 | 角色 | 部署位置（Windows 以 `%USERPROFILE%` 為家目錄） |
|---|---|---|
| `Claude/CLAUDE.md` | 全域日常工作指令（英文執行） | `~/.claude/CLAUDE.md` |
| `Claude/skills/project-starter/SKILL.md` | 專案啟動種子的 Claude Code 啟動器，只能手動呼叫 `/project-starter` | `~/.claude/skills/project-starter/SKILL.md` |
| `Claude/skills/alignment-summary/SKILL.md` | 「整理對齊事項」，只能手動呼叫 `/alignment-summary` | `~/.claude/skills/alignment-summary/SKILL.md` |
| `Claude/CLAUDE_修改脈絡.md` | 本檔，不部署 | — |

部署方式：把上表檔案複製到對應位置（若 `~/.claude/CLAUDE.md` 已有內容，先比對再合併，不直接覆蓋）。重新開啟 Claude Code 後以 `/memory` 確認使用者層級記憶已載入，以 `/skills` 或輸入 `/` 確認兩個技能出現。若設定了 `CLAUDE_CONFIG_DIR`，改放該目錄。

## 二、底本與改寫範圍

- 執行內容底本：`CODEX/AGENTS.md` v3.2（提交 `373fade` 時的 main）、`個人版自訂指令.txt` v2.0、`CODEX/Project_Starter_Seed.md` v3.2。
- 設計依據：`CODEX/AGENT_CONTEXT.md`（v3.2 修訂脈絡）、`自訂指令_修改脈絡.md`、`LLM通用指令設計憲法.md` 的職責分離與五維檢視。
- 平台依據（2026-12-16 實際查閱）：Claude Code 官方文件〈How Claude remembers your project〉（https://code.claude.com/docs/en/memory）與〈Skills〉（https://code.claude.com/docs/en/skills）。採用的要點：
  - 使用者層級 `~/.claude/CLAUDE.md` 每次啟動載入；各層 CLAUDE.md 為串接而非覆寫；建議單檔 200 行以內，越精確簡潔遵循越一致；CLAUDE.md 屬情境而非強制設定，需強制時改用 hooks 或權限設定。
  - 專案沒有 `CLAUDE.md`／`CLAUDE.local.md` 時，Claude Code 直接讀取 `AGENTS.md`（需 v2.1.277 以上）；有 `CLAUDE.md` 時只讀 CLAUDE.md，除非以 `@AGENTS.md` 匯入。使用者層級 `~/.claude/CLAUDE.md` 不影響此判斷。
  - 技能內容只在呼叫時載入；`disable-model-invocation: true` 可限定手動呼叫。
- 未改寫：`CODEX/dot.md`、`CODEX/Codex_Cloud.md`（各有專屬平台職責，使用者本次未要求）；`AGENTS_CN.md` 為 Codex 中文對照，本次未另建 Claude 中文對照（見第四節）。

## 三、主要對照與取捨

| 議題 | Codex 原規則 | Claude Code 版處理及理由 |
|---|---|---|
| 個人版自訂指令 | 在 claude.ai 另行設定 | 語言、隱私、分析、查證、自主決策、表達併入原則 1、2、4、5、7 及第三章；與 Codex 原則重疊者合併成單一定義，避免同一規則兩處表述（憲法原則三）。 |
| 全域篇幅 | 32,147 bytes | 約 24.5 KB。官方建議精簡，因此合併重疊句、刪除平台不適用語句，但保留授權、測試完整性、版本、交付、清理等防錯條文的判準，不改變其實質。 |
| 專案規則檔 | `AGENTS.md` | 沿用 `AGENTS.md` 作為 Codex 與 Claude 共用的唯一專案規則；只有需要 Claude 專屬規則時才建 `CLAUDE.md`，且必須先 `@AGENTS.md`，避免 CLAUDE.md 存在時 AGENTS.md 不再被讀。現有 VIDEO_STUFF 等專案無須新增檔案。 |
| 啟動種子 | 附件或指定正式文件，一次性 | 包成手動技能 `/project-starter`，正文只負責載入正式種子及 Codex→Claude Code 名詞對照，不複製 49 KB 種子內容，種子仍是唯一權威。 |
| 設備指南 | `CODEX_HOME` 的 `SHARED_ENVIRONMENT.md` | 先找 `~/.claude/SHARED_ENVIRONMENT.md`，沒有再讀 `~/.codex/SHARED_ENVIRONMENT.md`，同機共用一份設備指南。 |
| 權限 | 平台權限與確認 | 明定 Claude Code 權限提示只是下限，核准單次工具呼叫不擴大任務授權。 |
| 接續與壓縮 | 額度中斷、重啟、上下文壓縮後讀交接紀錄 | 加入 `/compact` 與自動壓縮；明定工作階段待辦清單與 auto memory 不能取代 README 指向的交接紀錄。 |
| 外部獨立審查 | 交付時提議 Claude 審查 | 改為提議由 Codex 或不共享本工作階段脈絡的另一個 Claude 對話審查；同工作階段的子代理不算獨立審查。 |
| Git | 未經核准不提交、加標籤、發布 | 保留，並承認雲端工作階段的平台指令可能要求推送分支；強制推送、重設、改寫共用歷史仍需明確核准。 |
| 整理對齊事項 | claude.ai 觸發詞 | 改為手動技能 `/alignment-summary`，可帶「含歷史」參數；不寫入記憶或專案紀錄。 |

## 四、待使用者裁決或觀察事項

- **中文對照**：沿用 Codex 已裁決的「英文執行、中文對照」原則撰寫英文執行檔；是否需要 `CLAUDE_CN.md` 對照版由使用者決定，新增後須與英文版同步維護。
- **版本號**：Claude 版為新文件，定 v1.0；與 Codex v3.2 版號獨立，日後依 Codex 修訂同步時於本檔記錄對應底本。
- **同步維護**：Codex 全域或種子修訂時，須核對本檔第三節對照是否仍成立。種子由技能直接讀取正式來源，原則上自動跟進；全域原則為改寫後的獨立文字，需人工同步。

## 五、驗收狀態

- 修訂者自審（非獨立驗收）：依憲法五維檢視——職責：全域、種子、技能、脈絡分層，種子不重述；一致性：授權、版本、清理條文與 Codex v3.2 判準一致；覆蓋：Codex 五個原則與五個步驟、個人版各節均有對應或明列未改寫原因；可理解性：平台名詞已對照；外部穩定性：不綁特定模型，平台行為以 2026-12-16 官方文件為據。
- 未驗證：實際部署後的載入（`/memory`）、技能呼叫、行為遵循及與專案 `AGENTS.md` 併用的實測；尚無外部獨立審查。
