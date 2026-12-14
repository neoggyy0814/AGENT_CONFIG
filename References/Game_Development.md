# 遊戲開發專業方法

版本：v1.0｜整理日期：2026-12-14

性質：跨 Agent 的專業選材與方法知識，非指令、固定流程或安裝授權；依成果、實際工具與適用條件選用。舊來源或初步估計不代表現行服務能力或已驗證成果。

## 1. 專業工作階段

| 工作階段 | 專業設計重點 |
|---|---|
| 遊戲設計 | 玩家目標、核心玩法、規則、操作、勝敗條件與遊戲循環 |
| 原型驗證 | 最小可玩原型、核心機制、操作感及技術可行性 |
| 系統與內容實作 | 遊戲狀態、角色、關卡、素材、介面、音效及系統相依關係 |
| 試玩與迭代 | 遊戲性、難度、平衡、操作回饋、異常行為及效能 |
| 成品交付 | 完整遊戲循環、啟動方式、資源完整性及目標裝置相容性 |

**關鍵專業判準：** 功能全部實作完成不代表遊戲具有可玩性；核心玩法宜在大量投入素材與關卡製作前獲得驗證。

參考來源：Unity Learn 與南加州大學 [遊戲設計與發行課程](https://learn.unity.com/course/design-and-publish-your-original-game-unity-usc-games-unlocked)、[原型製作](https://learn.unity.com/course/design-and-publish-your-original-game-unity-usc-games-unlocked/unit/prototyping)、[試玩測試](https://learn.unity.com/course/design-and-publish-your-original-game-unity-usc-games-unlocked/unit/playtesting)。

## 2. 技術選擇與代表性證據

| 需求 | 可考量方向 | 品質與部署重點 |
|---|---|---|
| 輕量 2D、教育遊戲 | 純前端或適用的遊戲引擎 | 輸入與操作、難度、回饋、離線資源；實際設備試玩 |
| 3D 探索、即時互動 | Godot、Unity 或可維護的網頁 3D 架構 | 模型、材質、碰撞、鏡頭、畫面與效能；依目標設備衡量 |
| 單機封裝 | 引擎的原生匯出／發行工具 | 交付物入口、資源完整、必要執行相依；在代表性設備驗證 |

原型應能操作核心循環，而非只有靜態截圖。物理、動作、影格率及記憶體等自動量測支持特定場景的判斷，不能代替實際試玩和主觀品質驗收。網頁 3D 另見 [Web_Development.md](Web_Development.md)。

來源脈絡：原《專案啟動種子》v3.0 附錄（Git blob `629905c5207a6a6c12433e4c98f8b990266dbafb`）；原始專業來源列於各節。
