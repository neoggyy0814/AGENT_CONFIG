# 桌面應用程式選型與交付相容性

版本：v1.0｜整理日期：2026-12-14

性質：跨 Agent 的專業選材與方法知識，非指令、固定流程或安裝授權；依成果、實際工具與適用條件選用。舊來源或初步估計不代表現行服務能力或已驗證成果。

## 1. 使用端與技術選擇

目標使用環境包含 OS 版本與架構、硬體、既有系統元件、安裝權限、連線、執行位置及維護成本。開發端 SDK 成功不證明使用端具備執行依賴；同一應用也不必預設製作多套封裝。可先依實際需求比較以下路線。

| 路線 | 優勢與適用條件 | 限制及驗證重點 |
|---|---|---|
| 靜態單檔 HTML | 既有瀏覽器即可操作、輕量介面及教材 | 離線資源、file URL、瀏覽器與本機資料；網頁方法見 [Web_Development.md](Web_Development.md) |
| 原生 Win32／靜態 C++ | 可小型封裝，依現有系統 API 運作 | OS API 最低版本、UCRT、直接與延遲載入、插件、第三方程式庫和授權；極簡無 CRT 範例不代表一般程式 |
| .NET Framework（如 net48） | 適合有相容既有 Framework 的設備；輕量 WPF／WinForms | 以對應參考組件編譯，核對實際 API、設定與目標設備執行階段，不將開發端參考組件交給使用者 |
| 現代 .NET 自包含 | 可連同所需執行階段發布，適用較新框架需求 | 容量、啟動、原生 DLL、暫存解壓權限、CPU 架構與 OS 支援；自包含不能延長 OS 支援期限 |
| Native AOT 或特殊工具鏈 | 依實際相依、反射及部署需求評估 | 裁剪、動態載入、原生工具及框架適用性，不能推定 WPF／WinForms 皆可直接採用 |

教學用途的低環境依賴是實際使用端需求範例，而非所有開發的固定技術限制；既有 Windows 10 22H2 可作舊設備相容性測試，不代表安全支援推薦。OS 與框架支援版本以官方現行清單及實際設備為準。需額外元件、雲端服務、特殊解碼器或權限的路線，須確認其實際效益、替代及限制。

## 2. 專業方法與驗證

| 階段 | 判斷依據 |
|---|---|
| 需求／使用 | 操作流程、輸入、輸出、資料保存、視窗及縮放、輔助或觸控需求、最低環境 |
| 架構／實作 | 選擇適當 UI、系統 API、資料與相依；版本鎖定及可重現建置 |
| 發布／封裝 | 可直接使用的完整成果；必要資源、編碼／字型、相依 DLL、系統元件、啟動入口；不依賴開發工具路徑 |
| 驗證 | 實際發布品的啟動、正常功能、失敗情境、結束／重啟、目標設備、網路／USB／唯讀位置（依使用需求） |

開發機建置、移除開發專用 PATH／環境變數的隔離執行及直接匯入檢查，能提供有限的依賴證據，不能代替真正乾淨機、標準帳號及目標政策下的執行。實際使用者不應為測試手動調整開發變數。封裝後補驗實際入口。防護攔截應回報限制而非繞過。正式交付路徑與版本依工程規則配置。

代表性小樣可分別驗證所選路線的建置、隔離執行與實際發布；容量及啟動測例不能套用完整產品。具體工具鏈版本、命令、數據與證據屬實際設備或專案的紀錄。

## 3. 原始來源

- Microsoft [.NET 支援政策](https://dotnet.microsoft.com/en-us/platform/support/policy)、[Windows .NET Framework](https://learn.microsoft.com/en-us/dotnet/framework/install/on-windows-and-server)、[參考組件](https://learn.microsoft.com/en-us/dotnet/framework/migration-guide/reference-assemblies)、[單檔部署](https://learn.microsoft.com/en-us/dotnet/core/deploying/single-file/overview)、[Native AOT](https://learn.microsoft.com/en-us/dotnet/core/deploying/native-aot/)、[Windows SDK](https://learn.microsoft.com/en-us/windows/apps/windows-sdk/downloads)。
- Microsoft [Windows 10 生命週期](https://learn.microsoft.com/en-us/lifecycle/products/windows-10-enterprise-and-education)、[Windows 11 發行資訊](https://learn.microsoft.com/en-us/windows/release-health/windows11-release-information)、[.NET 10 OS 支援清單](https://github.com/dotnet/core/blob/main/release-notes/10.0/supported-os.md)。

本文件為一般專業選材框架，不預設任何使用者的設備或已驗證工具鏈。
