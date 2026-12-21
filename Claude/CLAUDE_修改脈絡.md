# Claude Code 指令｜設計與修改脈絡

> 版本：v1.6｜最後更新：2026-12-20（台灣時間）
> 性質：設計依據、與 Codex 的對照、部署方式及驗收狀態。**不參與 Agent 執行，不構成第二套規則權威**；以 `Claude/` 內正式指令及使用者最新裁決為準。
> 整理說明：2026-12-20 依使用者指示重構。v1.1～v1.5 逐章紀錄（歷史決策對照表、Codex v3.5 驗收核對表、v1.5 逐條同步表）改為版本歷程與仍有效的裁決；近期修訂保留完整經過。重構前全文見 [`0e5aa38` 時的本檔](https://github.com/neoggyy0814/AGENT_CONFIG/blob/0e5aa38/Claude/CLAUDE_%E4%BF%AE%E6%94%B9%E8%84%88%E7%B5%A1.md)及 Git 歷史。舊文引用的 `CODEX/AGENT_CONTEXT.md` 5.x 節次指提交 `2affc90` 的版本。

## 一、現行狀態

| 儲存庫檔案 | 角色 | 部署位置（Windows 以 `%USERPROFILE%` 為家目錄） |
|---|---|---|
| `Claude/CLAUDE.md` | 全域常駐指令：原則、常駐防錯、技能觸發表、表達（v1.6） | `~/.claude/CLAUDE.md` |
| `Claude/skills/custom-engineering-method/` | 專業方法選型、開發／目標環境、計畫（Codex 步驟 1） | `~/.claude/skills/` 同名資料夾 |
| `Claude/skills/custom-task-handoff/` | 任務交接紀錄、長期脈絡、產物規劃、核心文件職責（步驟 1 接續、步驟 2） | 同上 |
| `Claude/skills/custom-verify-acceptance/` | 驗證、診斷、實際交付驗證、驗收標記（步驟 3） | 同上 |
| `Claude/skills/custom-formal-delivery/` | 交付、版本與回復、紀錄、回報、外部審查（步驟 4）；**Codex 共用正本** | 同上；Codex 以目錄連結共用 |
| `Claude/skills/custom-retention-cleanup/` | 保留與清理（步驟 5） | 同上 |
| `Claude/skills/custom-project-starter/` | 專案啟動種子的載入器，只能手動 `/custom-project-starter` | 同上 |
| `Claude/skills/custom-alignment-summary/` | 「整理對齊事項」，只能手動 `/custom-alignment-summary` | 同上 |
| `deploy/Deploy-AgentConfig.ps1`、`deploy/legacy-hashes.json` | Claude Code 與 Codex 共用部署腳本（v1.0.1） | 不部署，在目標機執行 |

- **部署**：以部署腳本統一部署兩個 Agent（第四章 4.3），先 `-DryRun` 再正式執行；重開 Claude Code 後以 `/skills`、`/memory` 確認實際載入。五個流程技能與 `CLAUDE.md` 是同一套全域指令，必須一起部署、一起更新。
- **驗收**：v1.6 及 2026-12-20 各項修訂為修訂者自審，未經獨立審查；部署腳本於使用者家用電腦 `-DryRun` 通過（`9fd66b4`）。技能自動觸發率、行為遵循未實測。

## 二、底本與平台依據

- 執行內容來源：`CODEX/AGENTS.md`（現行 v3.7）、`個人版自訂指令.txt`（v1.0 時為 v2.0）、`CODEX/Project_Starter_Seed.md`（現行 v3.4）。核心與流程技能為改寫文字，Codex 全域或種子修訂時須人工核對同步；種子技能直接讀正式來源。
- 設計依據：`CODEX/AGENT_CONTEXT.md`、`自訂指令_修改脈絡.md`、`LLM通用指令設計憲法.md`。
- 平台依據（2026-12-16 查閱 Claude Code 官方文件 [memory](https://code.claude.com/docs/en/memory)、[skills](https://code.claude.com/docs/en/skills)）：
  - `~/.claude/CLAUDE.md` 每次啟動完整載入，各層串接不覆寫；官方建議單檔精簡，多步驟或特定情境內容移到技能。
  - 技能平時只載入名稱與描述，描述決定自動使用時機；`disable-model-invocation: true` 限定手動。技能目錄可為符號連結（2026-12-20 查閱）。
  - 專案無 `CLAUDE.md` 時直接讀 `AGENTS.md`（2.1.277 以上）；有 `CLAUDE.md` 時須 `@AGENTS.md` 匯入。

## 三、長期有效的設計裁決

### 3.1 與 Codex 的對照

| 議題 | Claude Code 版處理及理由 |
|---|---|
| 個人版自訂指令 | 語言、隱私、分析、查證、自主決策、表達併入核心原則；與 Codex 重疊者合併為單一定義。claude.ai 的「指示」欄位放個人版自訂指令，不放本檔 |
| 專案規則檔 | 沿用 `AGENTS.md` 作為兩平台共用的唯一專案規則；需要 Claude 專屬規則才建 `CLAUDE.md` 並 `@AGENTS.md` |
| 啟動種子 | `/custom-project-starter` 只載入正式種子並做名詞對照，種子仍是唯一權威 |
| 設備指南 | 先找 `~/.claude/` 的 `SHARED_ENVIRONMENT.md`，沒有再讀 `~/.codex/` |
| 權限 | Claude Code 權限提示只是下限，核准單次工具呼叫不擴大任務授權 |
| 接續與壓縮 | `/compact` 與自動壓縮後讀交接紀錄；待辦清單與 auto memory 不取代交接紀錄 |
| 外部獨立審查 | 提議 Codex 或不共享脈絡的另一個 Claude 對話；同工作階段子代理不算獨立 |
| Git | 承認雲端工作階段平台指令可能要求推送分支；強制推送、重設、改寫共用歷史仍需明確核准 |

### 3.2 常駐核心＋流程技能（v1.1 起）

- **裁決**：使用者要求逐步拆小全域指令；Claude 版先拆，按 Codex 五步驟邊界切出程序，不新增調度、固定階段或中介層。這不推翻 Codex 側當時「暫不全面技能化」的裁決。
- **常駐**：語言、隱私、授權、證據與權威、查證、最小充分、自主決策、衝突處理、週期與根目錄、脈絡、執行、表達；以及失誤代價高、隨時可能發生的防錯短句（測試完整性、不推定驗收、Git 限制、未經授權不刪移覆寫），正式定義在核心，技能只引用。
- **按需**：五步驟程序。風險是 Claude 未判斷到觸發而漏載；緩解為技能描述寫明觸發情境、核心常駐觸發表。若發現漏載，先調整描述或把該條移回核心，不另建強制機制。
- **效力**：五個流程技能是全域指令的一部分（原則 8），與核心同一權責層。技能找不到時直接讀已部署 `SKILL.md`；仍不可用則說明缺漏、只停受影響決策，不推定授權、不自創程序規則、不覆寫已驗收成果（適用所有列出技能的單一規定）。
- **其他**：英文執行；是否另建中文對照由使用者決定。Claude 版與 Codex 版號獨立。全域層不採 hooks；紀錄維護的機械防呆放在專案層。

### 3.3 共用技能與命名

- `custom-formal-delivery` 是 Claude 與 Codex 唯一維護的正式交付程序正本，兩平台個人技能目錄直接連結同一目錄（見 `CODEX/AGENT_CONTEXT.md` 9.1、9.3）；平台特有規則仍由各自全域指令負責。
- 使用者自建技能一律 `custom-` 開頭，原廠與第三方識別字保留；`CLAUDE.md` Execution 與 Codex 開發環境規則同義。

## 四、2026-12-20 近期修訂經過

### 4.1 v1.6：共用正式交付技能與多作品交付配置

- 依 `CODEX/AGENT_CONTEXT.md` 第九章，原 Codex 步驟 4 與 Claude 舊技能功能對照後，合併為共用技能；新版須在交付相關決策前載入，不是等到正式回報才載入。觸發表改為「新增作品前、交付配置／版本／報告／封裝／交接等決策前」，一般問答與例行進度不觸發。
- 多作品專案出現專案根與各項目各有 `outputs`、報告重複分層（使用者回報）。Cycle and root 明定項目資料夾不是新專案，新作品前先套用專案共同交付配置；具體規則在共用技能，種子 v3.4 負責新初始化專案的配置固化。既有專案保留原配置，不追溯補寫、搬移或清理。
- 原則 6 補文件與副本重用、分檔須有用途；`project-starter` 種子底本改為 v3.4。

### 4.2 技能 `custom-` 前綴與恢復直接共用（`e371cec`、`8eae90a`）

- 使用者裁決自建技能統一 `custom-` 前綴。七個技能資料夾與 `name`、手動呼叫、觸發表、技能間引用同步改名；歷史紀錄保留舊名。
- 自審發現開頭另為 `formal-delivery` 重複定義一套備援，與通用備援重疊，依統一原則併為單一規定（3.2）。共用技能「Optional independent review」的平台對照改寫為不易誤讀的句型。
- 改名後 Codex 入口與正本同名，ChatGPT 為名稱不一致所設的入口間接層（`CODEX/skills/custom-formal-delivery/` 加參考檔）失去成因，依使用者裁決移除，恢復直接連結（`CODEX/AGENT_CONTEXT.md` 9.3）。

### 4.3 PowerShell 部署腳本（`4d96117`、`9fd66b4`）

使用者裁決兩個 Agent 以儲存庫內腳本統一部署，日後更新只執行更新後的腳本。起因是手動部署時多次出錯：儲存庫路徑不存在、提示詞誤貼進 PowerShell、未備份即 `robocopy /MIR` 的風險。

| 要求 | 腳本做法 |
|---|---|
| 不先備份不覆寫 | 技能先完整複製到同磁碟暫存區並核對雜湊，原目錄整個移入備份後才換上 |
| 失敗即停 | 先完成全部檢查才變更；robocopy 回傳碼 ≥8、雜湊或連結目標不符即停止後續相依步驟，並印出回復指令 |
| Junction | 比對既有連結的實際目標，不符即停止 |
| 回復 | 每次有變更建立唯一時間戳備份目錄，變更前逐項寫入 `manifest.json`；`-Restore` 依相反順序回復 |
| 實際設定目錄 | 依 `CLAUDE_CONFIG_DIR`、`CODEX_HOME` 或參數；不存在即停止 |
| 只退場本儲存庫舊技能 | 資料夾只有 `SKILL.md` 且正規化雜湊符合儲存庫歷史版本才移走；Codex 舊連結須指向 Claude 舊技能目錄；其他技能不動並列出略過原因 |
| 核心檔保護 | 現有 `CLAUDE.md`／`AGENTS.md` 非儲存庫歷史版本或上次部署內容時停止，`-AllowUnknownCore` 才覆寫（仍備份） |
| 三層驗證 | 檔案部署（雜湊、連結目標）、技能辨識條件（靜態 frontmatter、名稱不重複，不代表平台已辨識）、實際載入（重開後手動確認）分開回報 |

- `legacy-hashes.json` 由儲存庫歷史產生（去 BOM、CRLF→LF 後 SHA-256）；新增舊名稱退場時須重新產生。腳本為 UTF-8 含 BOM，供 Windows PowerShell 5.1 讀取中文。
- v1.0.1：使用者首次 `-DryRun` 發現 PowerShell 5.1 在 param 預設值內 `$PSScriptRoot` 為空，參數繫結即失敗（未做任何變更）；改在腳本本體推得路徑。修正後 `-DryRun` 正常。
- 使用方式：下載指定提交 ZIP、解壓、執行 `deploy\Deploy-AgentConfig.ps1 -DryRun`，確認後去掉 `-DryRun` 再執行；以固定提交確保兩台電腦一致。

### 4.4 原則 7 句序（`6803278`）

依 `自訂指令_修改脈絡.md` 5.1：原先先寫「when hard to judge, lean on reversibility」再寫「no-clear-winner trade-offs … for the user to decide」，可回復且無較優解的實質取捨同時適用兩句。改為先交裁決，「otherwise」才自主採用較優做法、難判斷時依可回復性；功能不增刪。

### 4.5 技能去版本號與文件讀者分工（2026-12-21，版本號不變）

- 依使用者裁決刪除所有技能內的版本號（上層指令、技能自身、種子來源）：不常更動，且易隨上層改版失準。
- 使用者確認文件依讀者分工：`outputs` 給使用者，根目錄文件給 Agent，`README.md` 兩者兼用；讀者不同即有重疊的必要。共用技能「Minimum sufficient documents」補明此分工：同一事實以 Agent 側為主紀錄，使用者側只依用途改寫必要內容並引用，不複製清單或可變狀態。「交接事項」改為給接手者的說明，任務細節引用交接紀錄。
- 「目前交付」原同時記於 `README.md`、交付索引及 `PROJECT_CONTEXT.md`；`PROJECT_CONTEXT.md` 改為只記最後驗收版本並引用索引（單一交付則其入口）。Codex `AGENTS.md`／`AGENTS_CN.md` 步驟 2 及種子同步，維持兩平台功能一致。
- 修訂者五維自審通過，未經獨立審查。

## 五、版本歷程

| 版本 | 日期 | 重點 |
|---|---|---|
| v1.0 | 12-16 | 由 Codex v3.2、個人版自訂指令 v2.0、種子 v3.2 改寫為 Claude Code 版；對照見 3.1 |
| v1.1 | 12-16 | 拆為常駐核心＋五個流程技能＋兩個手動技能（見 3.2）；核心 24.5 KB → 約 12.5 KB |
| v1.2 | 12-16 | 影音作品中斷後找不回需求：需求須存入專案可讀副本；紀錄隨工作更新、重型步驟前先寫接續點；週期結束核對專案文件涵蓋實際方法 |
| v1.3 | 12-17 | 每個工作階段首次在專案工作前（含子代理）先讀根目錄文件 |
| v1.4 | 12-17 | 交付集中單一位置；感知審查分工與跨 Agent 接續；依 Codex v3.5 獨立驗收核對項目補回能力選用證據、更正核心路線替換條件、複驗須使用者再次選用 |
| v1.5 | 12-18 | 隨 Codex v3.6 同步：預設規則通則、取證與試作邊界、交付位置合併、任務狀態一變即標註；ChatGPT 第二次審查 B-01～B-04 |
| v1.6 | 12-20 | 共用正式交付技能與多作品交付配置（4.1）；同日 `custom-` 前綴、備援單一化、部署腳本、原則 7 句序（4.2～4.4），版本號不變 |

## 六、待觀察

- 技能自動載入是否在對應時機發生，特別是交付決策前載入 `custom-formal-delivery`，以及純問答不載入正文。
- 部署腳本的正式執行、`-Restore` 回復及學校電腦部署結果；Windows Junction 在兩台電腦的辨識與載入。
- 核心規則的行為遵循；與專案 `AGENTS.md` 併用情形。
- Codex 全域或種子修訂時，核對 3.1 對照與核心改寫文字是否仍一致。
