# Claude Code 指令｜設計與修改脈絡

> 版本：v1.6｜最後更新：2026-12-20（台灣時間）
> 引用：本檔引用 `CODEX/AGENT_CONTEXT.md` 的 5.x 節次，均指提交 `2affc90` 的版本（[原文](https://github.com/neoggyy0814/AGENT_CONFIG/blob/2affc902ae4b86a373695a953703fe7c02b40ccc/CODEX/AGENT_CONTEXT.md)）；現行版已依主題整理。
> 性質：設計依據、對照、部署方式及驗收狀態。**不參與 Agent 執行，不構成第二套規則權威**；以 `Claude/` 內正式指令及使用者最新裁決為準。

## 一、文件與部署位置

| 儲存庫檔案 | 角色 | 部署位置（Windows 以 `%USERPROFILE%` 為家目錄） |
|---|---|---|
| `Claude/CLAUDE.md` | 全域常駐指令：原則、常駐防錯、技能觸發表、表達 | `~/.claude/CLAUDE.md` |
| `Claude/skills/custom-engineering-method/` | 專業方法選型、開發／目標環境、計畫（Codex 步驟 1） | `~/.claude/skills/custom-engineering-method/` |
| `Claude/skills/custom-task-handoff/` | 任務交接紀錄、長期脈絡、產物規劃、核心文件職責（步驟 1 接續、步驟 2） | `~/.claude/skills/custom-task-handoff/` |
| `Claude/skills/custom-verify-acceptance/` | 驗證、診斷、實際交付驗證、驗收標記（步驟 3） | `~/.claude/skills/custom-verify-acceptance/` |
| `Claude/skills/custom-formal-delivery/` | 交付單元、交付位置、版本與回復、紀錄、回報、外部審查（步驟 4） | `~/.claude/skills/custom-formal-delivery/` |
| `Claude/skills/custom-retention-cleanup/` | 保留與清理（步驟 5） | `~/.claude/skills/custom-retention-cleanup/` |
| `Claude/skills/custom-project-starter/` | 專案啟動種子的啟動器，只能手動 `/custom-project-starter` | `~/.claude/skills/custom-project-starter/` |
| `Claude/skills/custom-alignment-summary/` | 「整理對齊事項」，只能手動 `/custom-alignment-summary` | `~/.claude/skills/custom-alignment-summary/` |
| `Claude/CLAUDE_修改脈絡.md` | 本檔，不部署 | — |

部署：以 `deploy/Deploy-AgentConfig.ps1` 統一部署 Claude Code 與 Codex（第十五章），先加 `-DryRun` 檢查再正式執行；每次變更有唯一備份目錄，可用 `-Restore` 回復。腳本負責雜湊核對、Codex 共用技能連結及只退場本儲存庫的舊技能。五個流程技能與 `CLAUDE.md` 是同一套全域指令，必須一起部署、一起更新。部署後仍須重開 Claude Code 以 `/skills`、`/memory` 確認實際載入。設定了 `CLAUDE_CONFIG_DIR` 時腳本自動採用。

## 二、底本與依據

- 執行內容底本：`CODEX/AGENTS.md` v3.2（提交 `373fade` 時的 main）、`個人版自訂指令.txt` v2.0、`CODEX/Project_Starter_Seed.md` v3.2。
- 設計依據：`CODEX/AGENT_CONTEXT.md`、`自訂指令_修改脈絡.md`、`LLM通用指令設計憲法.md`（職責分層、單一定義、五維檢視）。
- 平台依據（2026-12-16 實際查閱）：Claude Code 官方文件〈How Claude remembers your project〉（https://code.claude.com/docs/en/memory）與〈Skills〉（https://code.claude.com/docs/en/skills）：
  - `~/.claude/CLAUDE.md` 每次啟動完整載入；各層串接不覆寫；建議單檔 200 行以內，較長會耗上下文並降低遵循；`@` 匯入不減少上下文成本。官方建議多步驟程序或只在特定情境適用的內容移到技能。
  - 技能平時只載入名稱與描述，呼叫後才載入正文並留在對話中；描述決定 Claude 何時自動使用；`disable-model-invocation: true` 限定手動呼叫。
  - 專案沒有 `CLAUDE.md`／`CLAUDE.local.md` 時直接讀 `AGENTS.md`（v2.1.277 以上）；有 `CLAUDE.md` 時須以 `@AGENTS.md` 匯入。
- 未改寫：`CODEX/dot.md`、`CODEX/Codex_Cloud.md`（各有專屬平台職責，本次未要求）。

## 三、主要對照與取捨（v1.0）

| 議題 | Codex 原規則 | Claude Code 版處理及理由 |
|---|---|---|
| 個人版自訂指令 | 在 claude.ai 另行設定 | 語言、隱私、分析、查證、自主決策、表達併入原則 1、2、4、5、7 及第四章；與 Codex 原則重疊者合併為單一定義（憲法原則三）。 |
| 專案規則檔 | `AGENTS.md` | 沿用 `AGENTS.md` 作為 Codex 與 Claude 共用的唯一專案規則；只有需要 Claude 專屬規則才建 `CLAUDE.md` 並先 `@AGENTS.md`。既有專案無須新增檔案。 |
| 啟動種子 | 附件或指定正式文件，一次性 | 手動技能 `/custom-project-starter` 只載入正式種子並做名詞對照，不複製種子，種子仍是唯一權威；種子 0.4 的「有效全域」對應 `CLAUDE.md` 加五個流程技能。 |
| 設備指南 | `CODEX_HOME` 的 `SHARED_ENVIRONMENT.md` | 先找 `~/.claude/`，沒有再讀 `~/.codex/`，同機共用一份。 |
| 權限 | 平台權限與確認 | Claude Code 權限提示只是下限，核准單次工具呼叫不擴大任務授權。 |
| 接續與壓縮 | 中斷、重啟、上下文壓縮後讀交接紀錄 | 加入 `/compact` 與自動壓縮；待辦清單與 auto memory 不取代交接紀錄。 |
| 外部獨立審查 | 交付時提議 Claude 審查 | 改為提議 Codex 或不共享本工作階段脈絡的另一個 Claude 對話；同工作階段子代理不算獨立。 |
| Git | 未經核准不提交、加標籤、發布 | 保留；承認雲端工作階段的平台指令可能要求推送分支；強制推送、重設、改寫共用歷史仍需明確核准。 |
| 整理對齊事項 | claude.ai 觸發詞 | 手動技能 `/custom-alignment-summary`，可帶「含歷史」；不寫入記憶或專案紀錄。 |

## 四、v1.1｜拆分為常駐核心＋流程技能（2026-12-16）

**使用者裁決：** v1.0 的 `CLAUDE.md` 約 24.5 KB，使用者表示 Codex 全域指令本已過大、希望逐步拆成技能；授權本次只更動 `Claude/CLAUDE.md` 及其所屬技能，`CODEX/` 等其他檔案不動，並要求拆分時尊重既有歷史決策。

**與歷史決策的關係：**

| 歷史決策（出處） | 本次處理 |
|---|---|
| E6「全面技能化暫不推進」、「知識模組化、按需讀取，不改成全面技能調度」（AGENT_CONTEXT 5.5、5.6，2026-12-14） | 該裁決針對 Codex 全域且當時暫緩，未否定技能化方向。本次是使用者對 Claude 版的新裁決，Codex 全域維持原狀；E6 在 Codex 側的狀態不變。拆分只按既有五步驟邊界切出程序，不新增技能調度、固定階段或中介層。 |
| 2.3 P1：全域約 28.8 KB 時「暫不拆分、不調容量」（2026-12-06） | 該判斷基於 Codex 的容量與載入機制；Claude Code 官方明確建議 CLAUDE.md 精簡並將程序移入技能，且使用者本次明確要求拆分。 |
| 2.2「合併條文，但不合併掉功能；保留各項工作的觸發條件與執行方向」；2.5「文件職責和工作流程不為減字而弱化」 | 技能內容沿用 Codex v3.2 原條文的判準（多數比 v1.0 濃縮版更完整，例如外審的差異優先與複驗方式、版本同版修正例外、交接紀錄取代規則）；每個技能附明確觸發條件，`CLAUDE.md` 第三章另列觸發表。 |
| 2.7 取消獨立結案；步驟 5 只管清理；正式紀錄與回報歸步驟 4 | 技能邊界照此切分：`formal-delivery` 含紀錄、交接核對及回報，`retention-cleanup` 只管保留與清理。 |
| 2.5 取消種子日常備援；種子自含初始化判準 | 種子技能只做載入與對照；日常規則仍由全域（核心＋流程技能）負責，不由種子補。 |
| 3.2 不增固定關卡、另一套任務清單或全面評測 | 技能不新增步驟；觸發表只是載入提示，不是核准點。 |
| 原則 5 權責順序、憲法原則三單一定義 | 五個流程技能明定為全域指令的一部分（原則 8），與 `CLAUDE.md` 同一權責層；各規則只在一處正式定義，其他位置只引用。 |

**效力與觸發時機的改變（須知）：**

- 常駐不變：語言、隱私、授權、證據與權威、事實查證、最小充分、自主決策、衝突處理、週期與根目錄、脈絡分類、執行、表達。
- 移入技能但核心保留常駐短句：測試完整性、不推定使用者驗收、Git／對外操作限制、未經授權不刪移覆寫。這些是失誤代價高、可能在任何時刻發生的防錯規則，因此正式定義留在核心，技能只引用。
- 由常駐改為按需載入：步驟 1 專業方法與環境、步驟 2 交接與文件、步驟 3 驗證細節、步驟 4 交付與版本、步驟 5 清理細節。風險是 Claude 未判斷到觸發而沒載入技能；緩解方式為技能描述寫明觸發情境、`CLAUDE.md` 第三章觸發表常駐、核心保留上述防錯短句。實際載入率未實測，若發現漏載，優先調整描述或把該條移回核心，不另建強制機制。
- 篇幅：`CLAUDE.md` 24.5 KB → 約 12.5 KB；流程技能合計約 24 KB，只在觸發時載入。

## 五、待使用者裁決或觀察事項

- **中文對照**：沿用「英文執行、中文對照」原則撰寫英文執行檔；是否需要中文對照版由使用者決定，新增後須同步維護。
- **版本號**：Claude 版與 Codex 版號獨立；v1.0 首版，v1.1 為同日結構拆分（未改規則判準）。
- **同步維護**：Codex 全域或種子修訂時，核對本檔第三、四節對照是否仍成立。種子技能直接讀正式來源；核心與流程技能為改寫文字，需人工同步。
- **觀察**：技能自動載入是否在對應時機發生；如需更強保證，可再討論 hooks 等機制。全域層目前仍不採用；紀錄維護另以專案層 hooks 處理（第七節）。

## 六、驗收狀態

- 修訂者自審（非獨立驗收）：以關鍵詞比對確認 v1.0 各條款均在核心或技能中有落點；五維——職責：核心＝原則與常駐防錯、技能＝步驟程序、種子技能＝載入器；一致性：防錯規則單一定義在核心，技能引用；覆蓋：Codex 五原則、五步驟及個人版各節皆有對應；可理解性：每個技能有觸發描述與來源步驟；外部穩定性：不綁特定模型，平台行為依 2026-12-16 官方文件。技能 frontmatter 以 YAML 解析通過。
- 未驗證：部署後載入（`/memory`、`/skills`）、技能自動觸發率、行為遵循及與專案 `AGENTS.md` 併用；尚無外部獨立審查。

## 七、v1.2｜規格引用與紀錄維護（2026-12-16）

**起因與裁決：** 見 `CODEX/AGENT_CONTEXT.md` 5.10。一項影音作品中斷後找不回需求全文，也沒有接續點；使用者指示依評估修正 `CLAUDE.md`，並處理全域維護失效。

**修改：**

- `CLAUDE.md` 第二章「Cycle and root」：需求須保留原文，或引用專案內可讀取的副本；對話訊息不算可用引用，只存在對話中的需求在實作前存入專案。
- `CLAUDE.md` 第二章「Execution」：紀錄在工作中持續更新；使用者告知剩餘額度偏低，或長步驟、重型步驟前，先寫接續點，因為中斷後無法補寫。Claude 無法自行偵測訂閱剩餘額度，所以觸發條件是使用者告知或步驟性質，而不是自動偵測。
- `task-handoff`：交接紀錄中的規格引用同樣須可由專案讀取；週期結束時核對 `AGENTS.md`、`ENVIRONMENT.md` 是否涵蓋實際使用的方法，多作品專案不得只描述早期作品。
- 其他四個流程技能只更新版本引用（v1.2），內容不變。`project-starter` 的種子底本改為 v3.3。

**與歷史決策的關係：** 3.2「不因模型可能漏讀而添加大量防禦規則；有具體失效才針對性補必要語句」。本次以該影音作品中斷這個具體失效為依據，只補三句；機械防呆放在專案層 hooks，不在全域建立強制機制。

**驗收狀態：** 修訂者自審，未經獨立審查；部署後載入及行為尚未實測。

## 八、v1.3｜開工前先讀專案根目錄文件（2026-12-17）

**起因與裁決：** 見 `CODEX/AGENT_CONTEXT.md` 5.16。

**修改：** `CLAUDE.md` 第二章「Context」加入：每個工作階段首次在專案開始任何工作前（含子代理），先讀 `README.md` 並將根目錄其他文件各看過一次；長紀錄讀結構、現況及任務相關章節；專案慣例（存放位置、配置、命名）優先於全域預設；委派給子代理或其他 Agent 時傳遞慣例或要求先讀。`task-handoff` 的交接紀錄讀取規則不變；五個流程技能只更新版本引用（`CLAUDE.md` v1.3、`AGENTS.md` v3.3）。

**驗收狀態：** 修訂者自審，未經獨立審查；部署後行為尚未實測。

## 九、v1.4｜交付成果與報告集中於單一位置（2026-12-17）

**起因與裁決：** 見 `CODEX/AGENT_CONTEXT.md` 5.18。

**修改：** `formal-delivery` 新增「Single delivery location」（與 Codex 步驟 4 同文），描述擴大為「交給使用者檔案或報告時」也載入；`CLAUDE.md` 技能觸發表 `formal-delivery` 列同步。條文只定義在技能，核心不重述。

**驗收狀態：** 修訂者自審，未經獨立審查；技能觸發率尚未實測。

## 十、v1.4｜感知審查分工與跨 Agent 接續（2026-12-17）

**起因與裁決：** 見 `CODEX/AGENT_CONTEXT.md` 5.19。

**修改：** `verify-acceptance` 新增「Perceptual review」（與 Codex 步驟 3 同文）；`task-handoff`「Entry and resumption」補其他 Agent 或工作階段接續時沿用同一套工具、指引、設定與成果位置，不重研究或推翻有效成果；`formal-delivery`「Formal records」補使用者裁決、模型判斷、工程證據與未確認事項分開標示。三項既有觸發條件已涵蓋，`CLAUDE.md` 核心不重述、不改觸發表。

**驗收狀態：** 修訂者自審，未經獨立審查；技能遵循情形尚未實測。

## 十一、v1.4 內容修正｜依 Codex v3.5 獨立驗收的核對項目對齊來源（2026-12-17，版本號不變）

**起因與裁決：** Codex 全域 v3.5 審查候選的獨立驗收（審查對象 `17ea7fe`，報告存於 claude.ai 專案文件）列出 F1～F4 必要修正及高風險核對項目。使用者指示以同一脈絡檢視 `CLAUDE.md` 及流程技能並修正，不動版本號。底本為 main `3a63909`（`CLAUDE.md` v1.4，來源 `CODEX/AGENTS.md` v3.4）。

**逐項核對：**

| 項目 | Claude 版狀態 | 處理 |
|---|---|---|
| F1 直接點擊入口、不預設多份封裝 | `formal-delivery`「Delivery purpose」完整保留 | 不改 |
| F2 前置品質驗證的高重工成本條件 | `verify-acceptance`「Early quality evidence」完整保留；觸發表與技能描述的較寬寫法只決定載入，判準仍由技能定義 | 不改 |
| F3 複驗審查須使用者再次選用 | `formal-delivery`「Optional independent review」寫成「On re-review prefer…」，缺選用條件（與 v3.5 候選同一缺口） | 改為「If the user chooses a re-review, prefer…」 |
| F4 擴大清理於提案前確認目標 | `retention-cleanup` 保留「before proposing broader cleanup」 | 不改 |
| 核心製作路線替換不一律要求核准 | `CLAUDE.md`「Execution」自 v1.0 起寫成替換核心路線前一律由使用者裁決，並遺漏「偏離已確認需求」；修改脈絡無此裁決，屬改寫偏差 | 改回 Codex v3.4 步驟 2：依品質、風險、可回復性及生命週期成本重判；重大品質取捨或偏離已確認需求才由使用者裁決 |
| E9 能力選用證據 | `CLAUDE.md`「Execution」只有「實際使用」，缺「僅安裝／整合必要且授權者」及考察、選用、安裝、實際使用、自製理由的比例化證據保存；`engineering-method` 只記替代或自製理由 | 於「Execution」補回兩句（常駐，因證據保存發生在執行期間） |
| 其他（驗收後狀態及回復資訊、設備條件、依新證據調整計畫、跨裝置可取得性、交接更新時點、感知審查、跨 Agent 接續、單一交付位置、無關清理、中間副本） | 各技能與核心均保留 v3.4 判準 | 不改 |

**篇幅：** `CLAUDE.md` 13,633 → 13,958 bytes（+325）；技能僅改一句。

**驗收狀態：** 修訂者自審，未經獨立審查；部署後行為尚未實測。

## 十二、v1.5｜隨 Codex v3.6 同步（2026-12-18）

**起因：** Codex 全域 v3.6 依使用者逐項裁定重構（見 `CODEX/AGENT_CONTEXT.md` 第七章）。本次只同步與 Claude 版共通的規則內容；Claude 平台特有寫法（`/memory`、`/context`、權限模式、技能觸發表）不變。

| 位置 | 修改 |
|---|---|
| `CLAUDE.md` 原則 3 | 「指定交付入口更新」改為「交付配置」另有授權規則 |
| `CLAUDE.md` 原則 4 | 恢復「使用者明確授權的指令」具效力 |
| `CLAUDE.md` 原則 6 | 取證規則改寫為：高成本下一步效益不確定時，先取得可能改變決定的低成本證據；選擇已明確則略過；確定性工作「優先」用工具 |
| `CLAUDE.md` 原則 8 | 新增「預設」通則：標為預設的規則只在使用者裁決或專案慣例未涵蓋時適用（取代「專案慣例優先於全域預設」逐項寫法） |
| `CLAUDE.md`「Context」 | 依使用者對 Codex 1B-4、1B-7 的刪除裁定，刪「專案慣例優先、委派時傳遞慣例」及「精準讀取、篩選輸出」；子代理自行讀根目錄文件的規定保留 |
| `CLAUDE.md`「Execution」 | 里程碑回報成果與驗證；「額度偏低或長步驟前寫接續點」改為通案：任務狀態一變即標註，紀錄隨時可接續 |
| `task-handoff` | 更新時點改同一通案；待接續事項可列同一紀錄；流程變更抽查改回「能否實際依流程執行」 |
| `verify-acceptance` | 感知審查依 Codex v3.6 簡化，保留跨 Agent 分工及感知範圍紀錄 |
| `formal-delivery` | 「本機正式交付」與「單一交付位置」合併為「交付位置」，取消根目錄最新版複本；核心檔固定檔名只留 `task-handoff`；回報須寫出交付資料夾實際完整路徑 |
| `retention-cleanup` | 穩定版本授權明示不另要求結案語句或重複核准 |
| 各技能標頭 | 版本引用改為 `CLAUDE.md` v1.5、`CODEX/AGENTS.md` v3.6 |
| ChatGPT 第二次審查（B-01～B-04，版本號不變） | 原則 2 補「給他人的產出只放讀者依用途所需、排除其無權或不需要的敏感資訊」，表達章改為引用原則 2；原則 4 明示其他資料為證據；Cycle and root 的規格存檔限已確認專案與授權位置；Context 補指令檔於工作階段中變更時確認現行內容；`engineering-method` 恢復「實質」與「考察」、指南不足仍針對性檢查；`formal-delivery` 補標示未確認跨裝置存取、說明審查意見採納或否決理由；AGENTS.md 自動讀取標明 Claude Code 2.1.277 以上、以實際載入為準（核心及 `task-handoff`） |

**驗收狀態：** 修訂者自審，未經獨立審查；部署後行為尚未實測。已部署的 `~/.claude/CLAUDE.md` 及技能仍為 v1.4，須重新部署才生效。

### 12.1 直接成果任務的試作邊界（2026-12-18，版本號不變）

依 `CODEX/AGENT_CONTEXT.md` 第八章使用者裁決：原則 6 明確禁止直接要求成果時額外製作試作成果，額度納入取證成本；另製試作限明確授權或必要前置證據缺口經使用者裁決。`engineering-method` 的低成本試作改依原則 6，`verify-acceptance` 前置驗證以正式實作中的代表性成果為原則，保留必要工程及感知檢查、人工驗收。`project-starter` 已引用同一種子 v3.3，無須另改。維持 v1.5；修訂者靜態自審，待獨立複驗、部署及行為確認。

## 十三、與 Codex 共用正式交付技能（2026-12-20）

採 `CODEX/AGENT_CONTEXT.md` 第九章的共同部署與驗收原則。本路徑 `Claude/skills/formal-delivery/SKILL.md` 同時為兩平台唯一維護正本，保留現行 Claude 部署位置、其獨立審查對象及其他五步驟技能；Codex 新增個人技能入口。共享技能內容以原 Codex 第 4 步與 Claude 舊技能功能對照，平台特有規則仍由生效全域指令負責。新版正式交付技能須在決策前載入，非待正式回報才載入。第 1 章原整批複製方式對尚未遷移的其他技能仍有效；正式交付技能依共用部署原則，不重複維護，且不強制遷移已驗證環境。使用者裁決正式採用及集中推送，未獨立複驗、部署或實測。

### 13.1 多作品共同交付配置

依 CODEX/AGENT_CONTEXT.md 9.1 的使用者回報及正式修正，CLAUDE.md 的 Cycle and root 與技能觸發表在新增作品前銜接共享技能；唯一交付配置的具體規則仍在正式交付技能，種子 v3.4 負責新初始化專案的配置、固化及文件核對；同步更新 project-starter 的種子版本註記。既有專案保留原有配置，不追溯補寫、搬移或清理；不另定義 Claude 專屬目錄制度。

## 十四、技能統一 `custom-` 前綴（2026-12-20，版本號不變）

使用者裁決：自建技能統一以 `custom-` 開頭以便辨識。底本為 `c26a7919bd6b7dcd96554cfb47b4495701caad84`。七個技能的資料夾與 `name` 改為 `custom-engineering-method`、`custom-task-handoff`、`custom-verify-acceptance`、`custom-formal-delivery`、`custom-retention-cleanup`、`custom-project-starter`、`custom-alignment-summary`；手動呼叫改為 `/custom-project-starter`、`/custom-alignment-summary`。`CLAUDE.md` 技能觸發表、各技能間引用、第一章部署表及現行對照表同步更新；Execution 補「新建的使用者自訂技能採 `custom-` 前綴，原廠與第三方識別字保留」，與 Codex 9.2 同義。開頭的技能備援原本另為 `custom-formal-delivery` 重複定義一套，依統一原則併成適用所有列出技能的單一規定（找不到時直接讀已部署 `SKILL.md`；仍不可用則說明缺漏、只停受影響決策，不推定授權、不自創程序規則、不覆寫已驗收成果）。共用技能「Optional independent review」的平台對照改寫為較不易誤讀的句型，內容不變。技能內容、觸發條件及權責不變；第十三章以前的歷史記載保留舊名。共用正本改名對 Codex 的影響見 `CODEX/AGENT_CONTEXT.md` 9.3。

**部署更新：** 先部署七個新名稱資料夾，重開後以 `/skills` 確認新名稱出現，再部署相同提交的 `CLAUDE.md`；確認後移除 `~/.claude/skills/` 下七個舊名稱資料夾，避免新舊技能同時被發現而重複觸發。Codex 改為直接連結同一正本目錄（見 `CODEX/AGENT_CONTEXT.md` 9.3）。雙機各自執行。

**驗收界線：** 識別字以工具全文比對，確認現行文件無殘留舊名；未經獨立複驗、目標機辨識及行為實測。

## 十五、PowerShell 部署腳本納入儲存庫（2026-12-20，版本號不變）

使用者裁決：兩個 Agent 改以儲存庫內 PowerShell 腳本統一部署，日後更新全域指令、拆分技能或同步兩台電腦只執行更新後的腳本，不再逐次交付長篇部署指令。新增 `deploy/Deploy-AgentConfig.ps1`（v1.0）及 `deploy/legacy-hashes.json`。全域指令、技能內容、版本號、共用技能架構及既有專案均不變。

腳本要求與對應：
- 不先刪改目的端：技能先完整複製到同磁碟暫存區並核對雜湊，原目錄整個移入備份後才換上，不對現有目錄使用 `robocopy /MIR`。
- 失敗即停：先完成全部檢查（來源檔、frontmatter、設定目錄、連結、磁碟）才變更；robocopy 回傳碼 ≥8、暫存或部署後雜湊不符、連結目標不符即停止後續相依步驟，並印出回復指令。
- Junction：既有連結比對實際目標，目標不符即停止不處理。
- 回復：每次有變更建立唯一時間戳備份目錄，變更前逐項寫入 `manifest.json`；`-Restore` 依相反順序回復部署前狀態，備份保留。
- 實際設定目錄：依 `CLAUDE_CONFIG_DIR`、`CODEX_HOME` 或參數；設定目錄不存在即停止。舊技能僅在資料夾內容只有 `SKILL.md` 且正規化雜湊符合本儲存庫歷史版本時退場；Codex 舊連結須指向 Claude 舊技能目錄；其他自訂或第三方技能不動並列出略過原因。
- 核心檔保護：現有 `CLAUDE.md`／`AGENTS.md` 非本儲存庫歷史版本或上次腳本部署內容時停止，須加 `-AllowUnknownCore` 才覆寫（仍備份）。
- 三層驗證分開回報：檔案部署（位元組雜湊、連結目標）、技能辨識條件（靜態 frontmatter、名稱不重複、經連結可讀，不代表平台已辨識）、實際載入（重開後手動確認）。

`legacy-hashes.json` 由儲存庫歷史產生（去 BOM、CRLF→LF 後的 SHA-256）；日後新增舊名稱退場時須重新產生。腳本檔為 UTF-8 含 BOM，供 Windows PowerShell 5.1 正確讀取中文。

使用方式（任一台電腦，以固定提交確保兩台一致）：

```powershell
$Ref  = "main"   # 建議改為要部署的固定提交
$Work = Join-Path $env:TEMP ("AGENT_CONFIG-" + (Get-Date -Format yyyyMMdd-HHmmss))
New-Item -ItemType Directory $Work | Out-Null
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest "https://github.com/neoggyy0814/AGENT_CONFIG/archive/$Ref.zip" -OutFile "$Work\src.zip" -UseBasicParsing
Expand-Archive "$Work\src.zip" $Work
$Src = (Get-ChildItem $Work -Directory | Select-Object -First 1).FullName
powershell -NoProfile -ExecutionPolicy Bypass -File "$Src\deploy\Deploy-AgentConfig.ps1" -DryRun
```

**驗收界線：** 修訂環境無 PowerShell，腳本僅經靜態自審，未實際執行；首次使用須先以 `-DryRun` 在目標機確認檢查結果，再正式執行。未經獨立複驗。

## 十六、原則 7 句序（2026-12-20，版本號不變）

依 `自訂指令_修改脈絡.md` 第十三章使用者裁決：原則 7 原先寫「when hard to judge, lean on reversibility」再寫「no-clear-winner trade-offs … for the user to decide」，可回復且無明確較優解的實質取捨同時適用兩句。改為先交裁決，「otherwise」才自主採用較優做法、難判斷時依可回復性；文字內容不增刪功能。靜態自審，未獨立複驗。

### 16.1 部署腳本 v1.0.1（2026-12-20）

使用者首次 `-DryRun` 實測：Windows PowerShell 5.1 在 param 預設值內 `$PSScriptRoot` 為空，參數繫結即失敗（未進行任何檢查或變更）。改為在腳本本體以 `$PSScriptRoot` 或 `$MyInvocation.MyCommand.Path` 推得腳本目錄，`-Source` 未指定時取其上層。其餘邏輯不變。
