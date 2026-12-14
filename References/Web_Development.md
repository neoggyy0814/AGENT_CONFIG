# 網頁與互動內容專業方法

版本：v1.0｜整理日期：2026-12-14

性質：跨 Agent 的專業選材與方法知識，非指令、固定流程或安裝授權；依成果、實際工具與適用條件選用。舊來源或初步估計不代表現行服務能力或已驗證成果。

## 1. 專業工作階段

| 工作階段 | 專業設計重點 |
|---|---|
| 需求與互動設計 | 使用情境、操作路徑、頁面結構、資料輸入與輸出 |
| 介面與架構規劃 | 版面配置、響應式設計、元件責任、資料流與狀態管理 |
| 功能實作 | 依功能相依性逐步建立可操作的成果，整合必要資料與服務 |
| 瀏覽器驗證 | 實際畫面、操作流程、不同裝置、無障礙、異常狀態及效能 |
| 建置與交付 | 目標環境、資源路徑、建置產物、部署及回復方式 |

**關鍵專業判準：** 程式碼正常執行不代表介面正確、操作順暢或符合實際使用情境。

參考來源：MDN [工作流程與程序](https://developer.mozilla.org/en-US/docs/Learn_web_development/Getting_started/Soft_skills/Workflows_and_processes)、[跨瀏覽器測試](https://developer.mozilla.org/en-US/docs/Learn_web_development/Extensions/Testing/Introduction)。

## 2. 技術選擇

| 成果／需求 | 候選路線 | 取捨及驗證 |
|---|---|---|
| 單檔工具、離線教材 | HTML／CSS／JavaScript，必要時編譯 TypeScript 後內嵌 | file URL、離線資源、無外部請求與實際瀏覽器操作；避免假設本機 fetch、跨檔 ES module 均可用 |
| 靜態互動網頁 | 靜態資源＋必要套件 | 確認載入路徑、部署環境、瀏覽器及目標設備；不需後端時無必須引入伺服器或資料庫 |
| 帳號、多人資料或私密 API | 適當的後端／服務與前端 | 權限、資料、費用、網路與回復；平台相依見 [Platform_Deployment.md](Platform_Deployment.md) |

## 3. 3D 互動網頁

| 路線 | 適用條件與代價 |
|---|---|
| Three.js 程式化幾何與簡單材質 | 規則形狀、數學與科學互動；不一定需要 Blender |
| Blender 或合法 GLB＋Three.js＋烘焙光影 | 自由視角與物件互動；須核對匯出材質、光照貼圖、比例及動畫，不能假定 Blender 所有效果都可移植 |
| 進階壓縮與最佳化（KTX2、網格壓縮、實例化、LOD、分區載入；必要時 Rapier） | 低階使用端有實際效能瓶頸才評估；先查 GPU、WebGL、載入、影格時間與記憶體 |

適用專業流程：場景需求及互動規則 → 模型／材質 → 資產最佳化與烘焙 → GLB 及紋理 → 前端狀態／操作 → 靜態部署或本機交付 → 使用端驗證。場景資料與學科／物理規則、互動介面適度分離。靜態光照可烘焙，移動物件及動態日照依需求考量即時或混合光照。固定視點可評估 360 度全景等較低成本方案。

小樣可依目標裝置設定初始效能預算，包含內部渲染解析度、可見幾何量、材質與紋理、載入容量及影格率。驗收依實際目標設備，含 WebGL 2／硬體加速、操作、代表性長時間穩定性、首載及並行負載；按需要提供畫質降級及非 3D 替代操作。預算須由實測調整，非通用固定規格或效能保證。

代表性小樣可測 WebGL 2、GLB 資產載入、物件點選與影格時間；低負載短測不能證明重後製、動態陰影、大貼圖、並行負載或跨設備使用情境。具體設備、版本、測試配置及結果屬實際設備或專案的紀錄。

參考來源：[Blender 烘焙](https://docs.blender.org/manual/en/5.0/render/cycles/baking.html)、[glTF 匯出](https://docs.blender.org/manual/en/latest/addons/import_export/scene_gltf2.html)、[Three.js GLTFLoader](https://threejs.org/docs/pages/GLTFLoader.html)、[KTX2Loader](https://threejs.org/docs/pages/KTX2Loader.html)。


來源脈絡：原《專案啟動種子》v3.0 附錄（Git blob `629905c5207a6a6c12433e4c98f8b990266dbafb`）；原始專業來源列於各節。

第 2、3 節補充通用技術選材及實測判準，實際可行性須由目標環境證據確認。
