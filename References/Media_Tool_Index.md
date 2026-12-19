# 影音工具與技能索引

版本：v2.3｜整理日期：2026-12-19

性質：跨 Agent 的選材知識，非指令、固定流程或安裝授權。與 [影音製作方法](Media_Production.md) 搭配選讀。以下是依功能與適用條件整理的候選組合，不是跨工具實測排名；設備實證、版本鎖定、權限及私有素材由設備指南與專案紀錄提供。表列技能與工具不限定 Agent；技能放置位置、外部技能寫死模型或外掛時的處理，以及能力確認方式，見[製作方法](Media_Production.md)開頭的跨 Agent 使用原則。

若首次在目標設備使用、未具備必要工具或技能，依[製作方法](Media_Production.md) §1.1 及本文件 §3.1 進行按需建置；教學解說見[專用工作流](Explainer_Video_Workflow.md) §0。已驗證可用且符合本次需求者直接略過。

## 1. 依影片類型選工具

影片類型與路線的對照集中在[製作方法](Media_Production.md) §2.1，分「程式路線」與「圖形介面、帳號或付費」；本索引不另列類型表，以免兩處不一致。下列第 2 節依功能整理工具，標「圖形介面」者需要操作圖形介面軟體或登入帳號：當下 Agent 具備該能力且使用者授權時可自行操作，否則提出建議交由使用者操作，再接手其產出檔案。

## 2. 工具與技能：功能、搭配及限制

證據標記：U＝曾有局部使用經驗，限表列功能，非公開可獨立重現的驗證證據；D＝曾閱讀表列的公開原始文件，非執行驗證，未逐項獨立重查；C＝候選或既有參考路線，尚未完整核對官方文件。各標記供選材參考，不代表目前已安裝、適用當前版本、已完成安全或品質驗證。實際採用時核對表列公開來源、版本、授權、平台與必要功能；具體設備實證留原機或專案。

### 2.1 編劇、導演、動態設計與品質審查

| 資源／原始來源 | 功能與搭配 | 選用界線 | 證據 |
|---|---|---|---|
| 影片編劇（[video-scriptwriter](https://github.com/SterlingChin/video-production-skills/blob/7c06790e9bc1d83662b749b2fa09e62fe8c2b1ef/skills/video-scriptwriter/SKILL.md)） | 先建立受眾與訊息主軸，再以口語單元撰稿、試讀、檢查解說及事實、交付旁白與場景規劃；V2.0.0 | MIT；按需求調整角色與寫作模式；中文語意及時長不套英文單字數；與知識底稿比對，來源查證及教學設計仍按工作流 | U |
| 說人話（[speak-human-tw](https://github.com/Raymondhou0917/speak-human-tw/blob/bbd893c485c4768bc5f7300a379f4bf8b270b2f4/SKILL.md)） | 台灣繁體中文文案潤飾、去除制式語感、保護事實及數字；V1.4.0 | MIT；適合編劇後的口語文案潤飾，不是事實查證、教學策略或 TTS；作者的 38 種寫作痕跡及 42 個評測案例不證明口語聽感 | U |
| 影片製作（[video-production](https://github.com/SterlingChin/video-production-skills/blob/7c06790e9bc1d83662b749b2fa09e62fe8c2b1ef/skills/video-production/SKILL.md)） | 與同庫編劇技能分工，含場景交接、暫用／選定音聲、動態分鏡、節奏、局部修改及可播放交付；V2.0.0 | MIT；既有動畫管線可沿用；不因技能範例安裝 Remotion、HyperFrames 或新語音模型，不照搬平台社群交付或額外核可程序；腳本相依（例如 Python、FFmpeg）依功能實際檢查 | U |
| [OpenMontage](https://github.com/OpenMontageInc/OpenMontage/tree/4daa0566053be270ee6109dee0b0c940bcce7301/skills) 之解說／動畫／敘事文件 | 研究摘要到腳本、腳本到場景的映射、畫面資訊逐步揭露及動態分鏡思考；詳見[設計模板](Explainer_Video_Templates.md) §6 | 框架內部參考文件，非全部為可獨立安裝技能；只借鑑方法，非整套框架／授權或渲染選型；固定敘事結構、時間、引擎及核可程序不直接照搬 | D |
| [motion-design-skill](https://github.com/LottieFiles/motion-design-skill) | 動作意圖、時長、緩動、進出場；搭配 GSAP 或其他時間軸 | 偏介面動效的設計知識，不是角色表演、骨架或美術生成器 | D |
| [motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) | 構圖、影格與動態品質檢查 | 早期專案；檢查結果不能代替觀看，先驗證執行相容性 | D |
| [cinetic](https://github.com/Leonxlnx/cinetic) | 宣傳影片、動態元件、分鏡及 Remotion 路線 | 可借鑑設計方法；採用元件前核對相依及授權 | D |
| [reanimate](https://github.com/NiazMorshed2007/reanimate) | 參考動畫拆解與時間比較 | 先確認 Windows、Bun 及 Agent 相容性；可用 FFmpeg 取樣替代部分功能 | D |
| [Remotion Skills](https://www.remotion.dev/docs/ai/skills) | 程式化影片製作指南 | 適用 Remotion 路線；不因技能存在而遷移引擎 | C |

**解說技能選型補充（2026-12-19）：** 上列影片編劇、說人話與影片製作為可互補的技能候選，優先以專案範圍安裝並取得本機辨識／調用、樣例輸出及品質證據。已核對公開原文（上述固定提交連結為查閱版本，不等於任何設備已安裝的版本）；技能放置及載入依 [Codex 官方指南](https://developers.openai.com/codex/skills)、各 Agent 的現行官方文件及專案授權。
- SterlingChin 同庫 [V2 驗證紀錄](https://github.com/SterlingChin/video-production-skills/blob/7c06790e9bc1d83662b749b2fa09e62fe8c2b1ef/VERIFICATION.md) 記載原作者執行 56 項 Python 測試、21 項 Chrome 播放器檢查、兩個技能的 Codex／Claude Code 專案層安裝及部分獨立 Agent 行為檢查。渲染樣例是合成測試素材，不能證明台灣華語口語品質或教育解說成效；獨立採用規模與跨設備相容性亦不足以稱已廣泛驗證。
- [speak-human-tw 說明及評測](https://github.com/Raymondhou0917/speak-human-tw/blob/bbd893c485c4768bc5f7300a379f4bf8b270b2f4/README.md) 提供 42 個案例（27 個應修改、15 個應保留）；原作者明示評測未衡量人味。此類文字檢核也不等於旁白實際聽感。
- 本機技能安裝、實際使用、成品品質及人工核可分別判定。2026-12-19 三項技能的表列版本已在同一短篇解說實際用於概念及口語檢查、視聽對照、停留及動態分鏡等工作，成品經人工驗收，故升為 U。Codex 使用既有技能；Claude Code 接續直接讀取技能文件及必要參考檔，未重新安裝或驗證原生自動觸發。此為整合實測，非各技能全部功能、教學效果或跨設備完整冷啟動均已驗證。採用時依 [解說影片製作工作流](Explainer_Video_Workflow.md) 控制前後期範圍及人工確認；不強制全套技能、一次安裝所有相依、轉換引擎或擴增交付項目。被個別技能涵蓋的程序不另重複定義。

### 2.2 美術、素材與角色

| 資源／原始來源 | 功能與搭配 | 選用界線 | 證據 |
|---|---|---|---|
| [ComfyUI](https://github.com/comfyanonymous/ComfyUI) | 本機生成圖像、背景及角色候選 | 模型授權、GPU／RAM、生成時間另驗；完整圖片不等於分層素材 | C |
| [anidoodle](https://github.com/alexgreensh/anidoodle) | 程式插畫與循環動畫風格 | 適合插畫與背景，不等於成熟角色表演系統 | D |
| [Inkscape](https://inkscape.org/) | 可編輯 SVG、分層及輸出 | 關節遮擋及隱藏區域需補繪 | C |
| [dotlottie-web](https://github.com/LottieFiles/dotlottie-web)、[LottieFiles](https://lottiefiles.com/) | 播放及重用設計師向量動畫 | 播放器不負責建立骨架；核對素材授權、指定影格控制 | C |
| [Openverse](https://openverse.org/) | 搜尋開放授權圖片及音訊 | 回原始來源確認授權、署名與修改條件 | C |
| [Rive](https://rive.app/)、[Spine](https://esotericsoftware.com/)、[Live2D](https://www.live2d.com/) | 分別評估向量骨架與狀態、2D 骨架蒙皮、動漫圖像變形 | 商業方案、編輯器自動化、執行階段授權及確定時間輸出均需確認；不可假定動作跨骨架通用 | C |
| [Blender](https://www.blender.org/) | 2D 蠟筆、骨架及 3D 資產 | 依版本驗證 2D 功能與渲染成本 | C |
| [Animation Mentor：表演選姿](https://www.animationmentor.com/blog/choosing-the-best-poses-for-your-acting-shot/) | 關鍵姿勢、角色意圖與表演設計 | 專業案例供設計參考，非自動動畫工具 | C |
| [Krita 圖層](https://docs.krita.org/en/reference_manual/main_menu/layers_menu.html)、[Qwen-Image-Layered](https://huggingface.co/Qwen/Qwen-Image-Layered) | 編輯分層點陣素材、候選 RGBA 分解 | 分層不等於可動骨架；遮蔽區補繪、模型資源與授權另驗 | C |
| [OpenToonz Plastic](https://opentoonz.readthedocs.io/en/latest/create_animations_using_plastic_tool.html)、[Spine 範例](https://jp.esotericsoftware.com/spine-examples) | 比較網格變形、骨架、權重及動作資源 | 編輯、自動化、匯出與執行階段授權分別核對 | C |
| [Blender Grease Pencil 骨架](https://docs.blender.org/manual/en/4.2/grease_pencil/modifiers/deform/armature.html)、[Blender Studio 教材](https://studio.blender.org/training/grease-pencil-fundamentals/) | 2D 骨架形變與成熟案例 | 文件及範例可能屬舊版，依實際版本核對 | C |
| [Spine Weights](https://esotericsoftware.com/spine-weights)、[Stretchyman](https://esotericsoftware.com/spine-examples-stretchyman) | 頂點權重、局部網格與多段形變案例；可借鑑至 Canvas 等既有引擎 | 閱讀案例不等於執行編輯器、引入執行庫或取得範例素材散布權 | D |
| 圖像生成技能或服務、精靈圖素材管線（各 Agent 可用者不同，例如 Codex 內建圖像生成技能） | 角色設定稿、精靈圖素材管線候選 | 依當前 Agent 實際可用工具、帳號方案及權限確認，沒有時改用 ComfyUI 或授權服務；生成圖像不保證角色一致或可動；核對透明圖集、格距、錨點及遮蔽區 | C |

### 2.3 資訊視覺化、動畫與輸出

| 資源／原始來源 | 功能與搭配 | 選用界線 | 證據 |
|---|---|---|---|
| [Manim](https://github.com/ManimCommunity/manim) | 公式、幾何、圖表及精確變換；可獨立渲染後合成 | 字型、LaTeX 相依及透明背景依需求測試 | D |
| [D3.js](https://d3js.org/) | 資料映射、圖表、地圖 | 與 SVG／GSAP 搭配時避免多套時間控制互相干擾 | C |
| [GSAP](https://gsap.com/docs/v3/)、[Anime.js](https://animejs.com/) | 時間軸、緩動、錯開出場。GSAP 已用暫停時間軸、標籤與絕對秒數定位，讓預覽與逐格擷取共用同一入口 | 功能重疊，通常選一個主時間軸；GSAP 只負責時鐘，不負責角色表演設計 | U（GSAP） |
| [Playwright](https://playwright.dev/)、[FFmpeg](https://ffmpeg.org/) | 確定時間擷取、合成、編碼、響度與檔案檢查 | 瀏覽器字型、影片尋址、影格完整性及音畫同步。已用於逐格擷取、離線網頁操作與本機播放測試；播放器掉格數含定位，不等於檔案缺格 | U |
| [Remotion](https://www.remotion.dev/)、[HyperFrames](https://github.com/heygen-com/hyperframes) | 程式化影片框架候選 | 比較既有輸出架構的實質差距；HyperFrames 的官方文件與候選搭配見 §2.6，依實際版本核對 | C |
| [Motion Canvas](https://motioncanvas.io/)、[比較](https://www.remotion.dev/docs/compare/motion-canvas) | TypeScript 程序式向量資訊動畫，內建公式與程式碼元件 | 開源；只繪 Canvas 內容，與 Remotion 擇一為主時間軸 | C |
| [OpenTimelineIO](https://github.com/AcademySoftwareFoundation/OpenTimelineIO) | 以程式產生剪輯時間軸交換檔，供剪輯軟體匯入精修 | 各剪輯軟體支援的欄位不同，匯入後核對轉場、速度與音軌 | C |
| [OBS Studio](https://obsproject.com/) | 圖形介面：真人示範的桌面錄影 | 程式路線的替代是 FFmpeg 螢幕擷取 | C |
| [Tweakpane](https://tweakpane.github.io/docs/) | 即時參數調整 | 保存參數及可重現設定，不以手動調整代替時間軸 | C |

### 2.4 3D 與特效

| 資源／原始來源 | 功能與搭配 | 選用界線 | 證據 |
|---|---|---|---|
| [Code to Video (C++)](https://github.com/petergpt/cpp-3d-styles/tree/839fc738a85513fc7bd14fb36076029e3d6ac89f/skills/code-to-video-cpp) | Python 3 執行 scripts/styles.py，find／show／code 選例，extract 到專案副本 | 同庫 MIT。已用選例及抽取。技能原文指定以特定模型及外掛做成片視聽複審，屬原作者環境，不作必要條件；該模型可用時可採用，否則改用其他可用的獨立審查，並記錄實際取得的畫面與聲音範圍 | U |
| [C++ 3D Styles](https://github.com/petergpt/cpp-3d-styles) | 精簡技能含本機索引、配方與原碼，按需取用。已改編花卉網格及 CPU 光柵器 | [MIT](https://github.com/petergpt/cpp-3d-styles/blob/839fc738a85513fc7bd14fb36076029e3d6ac89f/LICENSE)，保留聲明。影片未必隨附，Bash 腳本及編譯旗標需核對平台 | U |
| [Zig](https://ziglang.org/download/)、[Clang](https://clang.llvm.org/)、[libc++](https://libcxx.llvm.org/) | Zig 驅動內附編譯器及標準庫，已在 Windows x64 建置 C++20。一般命令列程式亦可用 | Zig MIT，LLVM 元件依 Apache-2.0 與 LLVM exceptions，隨附系統庫另查。確認目標 ABI、快取寫入與二進位輸出，不能假定有 OpenMP 或 GPU | U |
| [Zero Likes](https://github.com/simonw/zero-likes) | CPU 分層、預製字幕狀態、指定格及 RGB24 串流案例 | Linux、Bash、GCC、OpenMP、FFmpeg。未重跑。未確認整包程式與各素材的重用授權，僅參考方法 | D |
| [pbrt-v4](https://github.com/mmp/pbrt-v4) | [C++ 光追及 CPU／GPU 架構](https://www.pbr-book.org/4ed/Introduction/pbrt_System_Overview)，供後續研究 | 程式 Apache-2.0，場景另查。GPU 要求相容後端，未建置或測速 | D |
| [FFmpeg rawvideo](https://ffmpeg.org/ffmpeg-formats.html#rawvideo) | 接收逐格像素，尺寸、格式與幀率由外部提供 | 已用 RGB24 管線。跨平台注意二進位模式，[授權依建置及連結元件](https://ffmpeg.org/legal.html)核對 | U |
| [MPFB](https://extensions.blender.org/add-ons/mpfb/)、[資產說明](https://static.makehumancommunity.org/mpfb/faq/can_i_sell_models.html) | Blender 人體基體、形態鍵與元骨架起點，已保留眼口環線改形 | 外掛 GPL-3.0-or-later，官方核心網格及形變資產 CC0，其他素材另核。確認外掛與 Blender 版本相容 | U |
| [Rigify](https://docs.blender.org/manual/en/latest/addons/rigging/rigify/index.html) | 已用 Blender 隨附工具啟用並檢查元骨架 | 已查版本為 GPL-2.0-or-later，採用時核對隨附聲明。未驗證演出控制器、蒙皮、臉綁或嘴型 | U |
| [Scenario Blender 技能](https://github.com/scenario-labs/skills/tree/ba5474f9524b504f77834029e88bc6eac863325d/skills/dcc/blender) | expert 審查、sculpting 改形、retopology 查環線、uv-baking 查 UV、texturing-shading 材質、hair 導引曲線、rigging 元骨架、animation 相機插值、lighting-rendering 棚拍 | [MIT](https://github.com/scenario-labs/skills/blob/ba5474f9524b504f77834029e88bc6eac863325d/LICENSE)。依版本保留同層 scripts 與相容 bpy 環境。實用部分可本機執行，未驗完整烘焙或角色動畫。見 [製作方法](Media_Production.md) §3.3.2 | U |
| [Blender Python API（bpy）](https://docs.blender.org/api/current/)／[命令列渲染](https://docs.blender.org/manual/en/latest/advanced/command_line/render.html)／[Cycles 烘焙](https://docs.blender.org/manual/en/latest/render/cycles/baking.html) | 已用背景 Python 分件建立規則建築、相機、材質、場景射線檢查、Cycles GPU 算圖及烘焙、glTF 匯出與回讀 | 依相容版本及實際 GPU 核對，背景 Python 足以完成時無須另接 MCP；已用 bpy 不等於 MCP 曾參與，也不代表已用 EEVEE；與 Blender 或外掛的授權及必要依賴分開檢查 | U |
| Blender MCP（依實際連接器原始來源選用） | 按工具介面操作 Blender 場景的候選方式 | MCP 是連接與操作介面。分開確認安裝、可用工具、即時連線及實際工具呼叫；本次照片重建未有參與證據，不能以 bpy 腳本執行歸因於 MCP。已驗證的直接 CLI／腳本可優先沿用 | C |
| [OpenCV](https://docs.opencv.org/4.x/)／[SciPy least_squares](https://docs.scipy.org/doc/scipy/reference/generated/scipy.optimize.least_squares.html) | 已用 SIFT／FLANN、雙向配對及 RANSAC 檢查跨圖連結；以共同地標和穩健非線性擬合推導相機及相對幾何 | OpenCV 儲存庫標示 Apache-2.0、SciPy 標示 BSD-3-Clause，依實際版本及相依項目核對。檢視內點分布、遮擋、重複紋理及尺度前提；影像配對不等於已完成攝影測量，重投影殘差不等於實物誤差。方法見 [製作方法](Media_Production.md) §3.3.4 | U |
| [Modly](https://github.com/lightningpixel/modly)／[TRELLIS.2 GGUF 權重來源](https://huggingface.co/Aero-Ex/Trellis2-GGUF) | 已透過本機 API、官方 CLI 及相容擴充生成單圖網格和紋理，另做減面與多視角檢查；未採用桌面介面 | 已實測運作，住宅局部試作有缺層、破面、薄件及重複構件，生成網格與貼圖未進正式住宅成果。單案不代表其他模型或輸入；顯存實測非最低需求。Modly 儲存庫標示 MIT；擴充、模型權重、背景移除工具及素材授權各自依版本核對；不視為付費 Tripo 服務或其他模型已使用 | U |
| [COLMAP](https://colmap.github.io/) | 多視角攝影測量候選；照片約束的分件重建可先評估跨圖是否可靠重疊 | 本次僅評估，未取得執行及重建品質驗證證據；需足夠重疊、良好特徵分布與適當尺度條件 | C |
| [Filament](https://github.com/google/filament) | C++ 即時物理式渲染（PBR），gltfio 載入 glTF 2.0：骨架蒙皮、動畫片段混合、局部骨旋轉、形態鍵、陰影與環境遮蔽；後端 OpenGL、Vulkan、Metal。已用於通用骨架人物、動漫人物換裝與人物物件精確互動，以 OpenGL 離屏回讀逐格輸出，整合式顯示晶片可用 | [Apache-2.0](https://github.com/google/filament/blob/main/LICENSE)。依需求選用（製作方法 §2.1），具體效能數據留專案紀錄。Windows 預編譯庫需 MSVC 與 Windows SDK 連結；長序列可每隔數十格沖清 GPU 指令；跨 GPU 像素不保證逐位元一致。需 GPU 驅動支援所選後端 | U |
| [ozz-animation](https://github.com/guillaumeblanc/ozz-animation) | C++ 骨架動畫執行階段：載入、取樣、混合，附 glTF／FBX 轉換工具；與渲染器無關，可接 CPU 光柵器 | MIT。FBX 轉換需另取 FBX SDK。未實測，待 CPU 骨架人物專項 | C |
| [VRM Add-on for Blender](https://extensions.blender.org/add-ons/vrm/) | 匯入與匯出 VRM 動漫風角色，沿用其骨架或轉 Rigify。已用於匯入 VRM 0.x，取出臉髮網格轉入既有骨架人物並輸出 glTF | 核對外掛與 Blender 版本；MToon 材質與彈簧骨需另處理；VRM 模型的使用條款寫在模型中繼資料，逐一確認。官方 CC0 範例模型（如 Sendagaya Shino）可作臉髮資產起點，其他款式逐款核對 | U |
| [Quaternius](https://quaternius.com/) Universal Base Characters、Universal Animation Library | CC0 人物與動作庫（走、待機、跳躍等），骨架可跨作品沿用 | 換角需核對關節與綁定姿勢；不同片段腳距不同，混合邊界可能滑步；裙裝、坐姿與接觸需另修（製作方法 §3.3.3） | U |
| [Blender IK 約束](https://docs.blender.org/manual/en/latest/animation/constraints/tracking/ik_solver.html) | 以 bpy 設雙骨鏈 IK 求解手腳接觸，逐格烘焙局部旋轉後打包 glTF，交給渲染端播放 | 限制鉸鏈、停用伸長，方向套回原骨長；求解殘差設門檻，超標先停再調姿勢規則 | U |
| [VRoid Studio](https://vroid.com/en/studio) | 圖形介面：建立動漫風 3D 角色並輸出 VRM | 輸出的 VRM 檔再進程式路線 | C |
| [Mixamo](https://www.mixamo.com/)、[常見問題](https://helpx.adobe.com/creative-cloud/faq/mixamo-faq.html) | 圖形介面與帳號：自動綁骨與現成動作庫，下載 FBX 後以 Blender 重定向 | 免費、可免權利金商用，需 Adobe 帳號；企業帳號與部分地區不可用 | D |
| [blender-skills](https://github.com/EL4CTEO/blender-skills) | 建模、打光、動畫及渲染指導 | 技能支援版本需與 Blender 實際版本核對 | D |
| [Three.js](https://threejs.org/)／[GLTFLoader](https://threejs.org/docs/pages/GLTFLoader.html) | 網頁 3D；已用 GLB 載入、旋轉／平移／縮放、材質與靜態遮蔽貼圖、單檔離線封裝及操作效能改善 | Three.js 儲存庫標示 MIT。核對材質、UV、著色器、WebGL 與裝置；模擬行動裝置測試不等同真機，Safari 未驗證；方法見 [Web_Development.md](Web_Development.md) §3 | U |
| [three.quarks](https://github.com/Alchemist0823/three.quarks) | 網頁粒子特效候選 | 驗證版本、粒子負載及離線輸出，未由 Three.js 的實作推定本工具已實測 | C |
| [react-postprocessing](https://github.com/pmndrs/react-postprocessing) | React Three Fiber 後製效果 | 非原生 Three.js 的直接替代；不為單一效果引入 React | C |
| EffectCraft | Rust 動態圖像／合成候選 | 同名專案尚未消歧，無可靠原始來源前不據以安裝 | C |

### 2.5 聲音、字幕與影音分析

| 資源／原始來源 | 功能與搭配 | 選用界線 | 證據 |
|---|---|---|---|
| [PrimeTTS](https://huggingface.co/Luigi/PrimeTTS/blob/7c47a46121d7006b2fc3cf7c49349fe5a86a9c5d/README.md)、[注音前端](https://huggingface.co/Luigi/PrimeTTS/blob/7c47a46121d7006b2fc3cf7c49349fe5a86a9c5d/scripts/frontend_bopomofo.py) | v2.1 Bowen，ONNX Runtime CPU 以人工校對注音離線試句。核對空韻、聲調、blank 與短停符號 | 模型卡列 Apache-2.0，依說明標示 AI 合成，音色來源與發行權另核。未驗任意文本離線轉音、跨平台一致性或長篇表演 | U |
| [edge-tts](https://github.com/rany2/edge-tts)、[Meta MMS](https://huggingface.co/facebook/mms-tts-nan) | 華語／閩南語等語音候選。edge-tts 已用於華語旁白與詞界字幕時碼；MMS nan 已在 CPU 試作台語旁白 | Edge 需連線，服務使用與發布權利另查；句界可能互疊數十毫秒，可改逐句獨立合成並依波形修首尾。MMS 為 CC BY-NC 4.0（限非商業），字音、停頓與腔口須人工校音 | U |
| [VoxCPM2](https://github.com/OpenBMB/VoxCPM/)、[模型卡](https://huggingface.co/openbmb/VoxCPM2)、[官方示範](https://huggingface.co/spaces/OpenBMB/VoxCPM-Demo) | 2B 生成式語音、文字聲音設計、參考音控制；公開 Gradio 示範可取得 MP3。本機量化版及完整模型皆已用於試音；完整模型以文字描述選聲、接續生成整篇短片旁白後切段，成品經人工驗收 | 官方模型 Apache 2.0；官方 GPU 路線文件的顯存估計未另行驗證。完整及量化版的短句對照、口音、少用字及聲線界線見製作方法 §3.4.1–§3.4.3；勿將示範音質與本機推論直接等同 | U（量化及完整本機路線）／D（公開示範站） |
| [audio.cpp](https://github.com/0xShug0/audio.cpp/releases/tag/v0.9.8-mr3-acemusic)、[語音文件](https://github.com/0xShug0/audio.cpp/blob/v0.9.8-mr3-acemusic/docs/tts.md#voxcpm2)、[GGUF](https://huggingface.co/audio-cpp/audio.cpp-gguf/tree/main/VoxCPM2-GGUF) | 第三方 VoxCPM2 CPU 量化推論；該版 Windows x64 可攜發行檔搭配 Q8_0（約 2.96 GB）已在無獨顯的 16 GB 桌機離線實測，同 seed 同參數逐樣本可重現 | 配對引擎與轉換格式、核對雜湊及授權；不混用不同轉換器權重。生成較音長慢數倍，執行緒加多效益有限。長段旁白、跨機重現未驗證（製作方法 §3.4.1） | U |
| [VoxCPM2.cpp](https://github.com/DongyuAI/VoxCPM2.cpp) | 另一 GGUF 推論候選 | 初步支援，Windows 編譯及量化品質另驗；不假定與 audio.cpp 相容 | D |
| [BlueMagpie-TTS V2](https://github.com/OpenFormosa/BlueMagpie-TTS-v2)、[模型卡](https://huggingface.co/OpenFormosa/BlueMagpie-TTS-v2)、[試音](https://tts.openformosa.com/) | 台灣華語／台語、聲音描述、[讀音與時長標記](https://github.com/OpenFormosa/BlueMagpie-TTS-v2/blob/main/docs/markup.md)；官網可下載 PCM WAV | V2 Apache 2.0，權重須登入同意使用政策，與免登入試音分開；保留浮水印及 AI 標示，第三方元件另查。官方 Linux 路線約 6 GB 顯存，模型與 Barbet 約 4.9 GB；Windows 原生相依待驗。區段時長不等於整檔時長 | D |
| [雅婷 TTS](https://developer.yating.tw/)、[價格](https://developer.yating.tw/pricing) | 台灣華語及台語商業 REST API | 試用點數、音色、計費及發布權利依帳號與現行條款；公開試聽不等於免費 API | D |
| [ElevenLabs API](https://elevenlabs.io/docs/api-reference/text-to-speech/convert)、[MCP](https://github.com/elevenlabs/elevenlabs-mcp) | 角色語音與情緒控制 | 原本機 MCP 已標示棄用並導向託管版；依需求選正式 API。匿名預覽不等於可下載原檔；免費方案發布、署名及音色限制另查 | D |
| [Gemini TTS](https://ai.google.dev/gemini-api/docs/speech-generation)、[條款](https://ai.google.dev/gemini-api/terms) | 自然語言控制語氣、口音及角色 | 免費層資料使用、年齡及用戶端限制、費率與模型資格須核對；教師製作端與學生直接操作分開評估 | D |
| [Azure Speech](https://learn.microsoft.com/azure/ai-services/speech-service/language-support?tabs=tts)、[定價](https://azure.microsoft.com/pricing/details/cognitive-services/speech-services/) | 台灣華語標準神經語音、SSML；進階音色候選 | 標準免費額度不必然涵蓋進階音色；區域、音色、計費及發布權利另查，不以 Edge 朗讀替代正式 API 證據 | D |
| [Rhubarb Lip Sync](https://github.com/DanielSWolf/rhubarb-lip-sync) | 命令列由 WAV／OGG 產生 2D 口型時間表（基本六口型 A～F，另有 G、H、X），輸出 TSV、XML、JSON，可匯入 Moho、OpenToonz、Spine 等 | 預設辨識器僅英語；中文用 phonetic 模式，精度較低，原速檢查閉唇與停頓。採用前核對授權與 Windows 發行檔 | D |
| [librosa](https://librosa.org/) | 節拍與音訊特徵分析 | 拍點估計須抽聽；不提供音樂授權 | C |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper)、[WhisperX](https://github.com/m-bain/whisperX) | 語音辨識、字幕與詞級對齊 | 已有逐句 TTS 時碼時通常不必反向辨識；語言、模型及硬體另驗 | C |
| Agent 影片理解、外部影片理解模型、FFprobe | 參考影片分析、連續動態與聲畫審查、工程檢查 | 各 Agent 與模型能讀取的影格、運動與聲音不同，依實際介面確認；製作端看不到連續動態時，可交具影片理解能力的外部模型審查（2026-12 可用實例 GPT-6.3-Astra，非必要條件），不足時以 FFmpeg 抽格、音訊分析或人工補足；抽格可能漏掉快速動作 | C |

角色資源可依可編輯單位（整張圖、分件、網格、骨架、動作或表情）、案例可借鑑的方法、實際整合限制比較。角色說話另依[影音製作方法](Media_Production.md)區分無台詞演出、嘴型同步及語言表演，不因有旁白即需要嘴型控制。

**VoxCPM2 參數實測補充（2026-12-19）：** 本案 audio.cpp 推論版本僅提供 `--reference-text` 時，逐字稿未生效；同句同條件下有無逐字稿得到相同雜湊，查核後增加 `--request-option ultimate_clone=true` 才啟用相應模式且輸出改變，但人工試聽仍有口音問題。先查實際版本文件、選項相依與執行證據，再以受控短句比較；隨機生成的輸出差異或相同結果本身不宜當成所有版本與參數的充分證明。參考音長度、取樣率與可用模式依所用引擎核對，不把單一測試環境上限寫成通用規格。完整模型及量化文字描述均有短句認可證據，詳見 [製作方法](Media_Production.md) §3.4.3。

### 2.6 動態圖文、簡報式動畫及元件庫

詳細搭配、原始來源、選用條件及資產整合見[動態視覺元件庫使用指南](Motion_Graphics_Library.md) §3–§6。候選來源依功能分工：HyperFrames（官方影片框架、CLI、Registry 與技能）、GSAP Skills（動態排程）、Frontend Slides（簡報設計及視覺方法）、Herk Edit Kit（候選元件、風格、場景）、Remotion Skills（替代的既有程式化影片路線）。公開方法與文件已有參考（D），上述新搭配未完成本機使用或人工驗收；不因此將任何個別元件標為 U。保留現有引擎依需求選用，不強制全套安裝或整庫複製。已具有效證據的版本、工具和元件直接沿用，新增或跨引擎移植時先做代表短片。**指定新工具／技能組合的品質驗證**另依[元件庫指南](Motion_Graphics_Library.md) §3.1：於後期真正取用指定能力並記錄各分工的實際使用證據，不能以現有替代引擎成片或安裝清單當作通過。

## 3. 選型及維護方法

角色動畫可保留既有合成時間軸，另比較可指定時間的角色執行階段與離線透明影格序列。前者需驗證倒跳、狀態重建、遮罩及變形支援；後者需驗證透明度、預載、容量、局部替換及原始動畫工程可編輯性。兩者均須確認同一時間點的輸出一致性。大型圖像模型先依實際硬體、記憶體、授權及推論成本篩選，不由其他 GPU 的支援紀錄推定可用。

成熟工具也可作為專業方法來源：若既有引擎足以實作所需的局部權重、網格形變或表演控制，可先借鑑原理並以代表性試片驗證，不必為此遷移整套工程。閱讀文件、執行工具、引入執行庫與重用素材的證據及授權各自區分。

技能可用、已讀取、實際執行及品質效益是不同證據；程式庫存在亦不代表使用其進階功能。一般製片選型以實際能力缺口為準，不要求逐項試用所有技能；指定技術實驗則以研究對象及要取得的證據為準，見製作方法 §1.1，不因既有方案可成片而略過。

- 依作品需求先查製作方法 §2.1，再選讀第 2 節；工具功能重疊時優先沿用已有有效證據的方案。新工具的比較以所需品質、控制或整體成本的實質價值為準；初始品質需求已明確時不必等待既有方案失敗。
- 角色美術、骨架、動作素材、表演指導與渲染是不同能力；成熟時間軸函式庫不能代替角色美術或動作設計。先看代表性姿勢及短動作，必要時比較成熟資源；不以位置誤差或流暢度代替表演品質。
- 外部技能與素材應核對來源、授權、維護狀態、相依及執行權限；熱門程度只是採用訊號。對外部程式與技能內容按生效安全規則處理，不直接執行未知安裝腳本。
- 試片可按需求保留影片、原始碼、版本、時間、品質評價及限制；正式實證、局部實證、文件確認、待調查與已知限制分開記錄。公開索引只保存一般方法及公開來源；具體證據留設備或專案。失敗方案記錄適用條件，條件改變才值得重試。
- 更新以新增需求、實質品質差距、版本或授權變更、有效實證為觸發；不要求例行重查全部工具。引用既有方案仍須符合當前設備及用途。

### 3.1 缺少環境、工具或技能時的操作入口

本節只提供建置方法與依來源查找的入口；選型依 §1、§2 與實際製作需求。具備目標設備的操作及安裝授權時，Agent 應主動補齊可合理自行處理的必要缺口，不把一串安裝建議交給不熟悉工具的使用者自行研究。若已取得相同環境及功能的有效證據，直接使用，無須重跑安裝及初始化。

1. **查目前狀態。** 依專案／設備紀錄及實際可用入口辨識系統與資源、必要工具版本、Agent 可讀取的技能及相依。區分已驗證可用、已安裝但待驗證、未安裝、不適用及受阻；只有待驗證或缺少項目需要動手。若所需能力已有成熟、等效且相容的現有技能，沿用而非重複安裝。
2. **按需選擇與安裝。** 工具／模型選自本索引相應功能及官方原文，確認平台、版本、授權、來源、相依及必要權限。優先專案範圍或既有共用環境的適用工具，保留正常工作版本。技能依當下 Agent 支援的安裝或載入方式，包含完整 `SKILL.md` 及該技能必要的參考、腳本或資產，保留授權與來源版本；勿不經審查執行第三方安裝腳本。以 Codex 為例依 [官方技能指南](https://developers.openai.com/codex/skills) 使用現行安裝入口或專案 `.agents/skills/`；其他 Agent 依其現行官方方法，不假設皆支援同一位置、格式擴充或技能調用。僅安裝技能不保證其相關執行工具、模型或服務已就緒。跨 Agent 已有同一專案技能直接讀取 `SKILL.md` 與必要參考、腳本並使用的實例；若原生清單未發現它，先核對其讀取與實際功能，無須為同一任務複製安裝。此法不等於原生自動觸發，亦未驗證以符號連結等方式共享技能的相容性。
3. **解說技能的補足。** 對解說類影片，依 §2.1 優先選用已選定的影片編劇（video-scriptwriter）、中文潤飾（speak-human-tw）、影片製作（video-production）；需要的技能缺少且相容、授權允許時依上述方式安裝，已具備等效有效能力者可沿用。非台灣華語文稿不強套中文潤飾技能，純靜態規劃不必提前裝渲染器。其他動畫、美術、語音、資料圖解及驗收工具按實際路線選擇，不強制載入所有技能。
4. **驗證及紀錄。** 檢查 Agent 能辨識／讀取及實際使用的新技能，對應功能以短文案、少量影格、試音、短合成或播放器開啟等最小案例測試；按需驗證語言、離線、字型、解碼及目標設備。記錄實際版本／提交、位置、操作方式、來源及可觀察結果（具體資料留設備或專案）；共用工具若來自特定 Agent 附帶環境而非系統 PATH，記錄實際可執行入口與依附性，接續者按需核對可用性，避免無謂重裝；不以指令執行成功、公開案例或技能檔存在代替能力及成品品質。已安裝但證據不足者優先直接測所需能力，無須先重裝。
5. **受阻處理。** 校園或學生設備可能受網路、安裝權限與資源限制；只在授權範圍操作，優先用相容的既有工具或可攜／專案範圍方案，不自行變更學校管理設定、付費、建立外部帳號、公開發布或上傳私人素材。不能安裝／使用時，說明受影響功能，採合理替代或提供可直接執行的交接；其他不受阻的內容工作繼續。目標環境的實際建置不等於此索引的公開選材知識。

來源與證據界線：本索引以 [影音製作方法](Media_Production.md) 及表列公開來源為選材入口。D 僅表示曾閱讀公開原始文件，未逐項獨立重查；C 不構成官方功能或現行版本的完整查證。

角色動畫候選資源的適用性依表列公開文件及實際需求評估；未確認的功能、版本及操作能力須另行核對。

Spine 權重與 Stretchyman 為公開方法參考，文件查閱不等於編輯器實測、引入執行庫或素材散布授權。

語音候選的公開示範、正式帳號 API、完整本機模型及 CPU 量化路線為不同能力，須分別取得適用證據。公開示範可供試音及評估，不證明正式 API 或離線路線可用；服務條件以採用時核對為準。

2026-12-16 v1.4 更新｜新增 U 與專用渲染資源。案例文件查閱、局部改編與完整重跑分開標示。

2026-12-16 v1.5 更新｜補入人體建模、元骨架、專業技能與離線試句的局部使用證據。

2026-12-16 v1.6 更新｜改為跨 Agent 通用：圖像生成改列為依 Agent 可用的技能或服務；C++ 技能內指定的複審模型標為原作者環境設定，不照搬。

2026-12-16 v1.7 更新｜第 1 節新增生成式影音平台列，並將 C++ 列改以擅長類型描述；完整類型對照見製作方法 §2.1。

2026-12-16 v1.8 更新｜影片理解列補外部模型審查與目前可用實例；生成式平台列標為人工選項。

2026-12-16 v1.9 更新｜第 1 節類型表移至製作方法 §2.1，避免兩處矛盾；新增 Motion Canvas、OpenTimelineIO、OBS（人工）、VRM 外掛、VRoid Studio（人工）、Mixamo（人工）、Rhubarb Lip Sync。

2026-12-17 v1.11 更新｜VoxCPM2 本機量化路線與 audio.cpp 依離線實測改為 U，補聲線一致性界線與操作要點。

2026-12-17 v1.10 更新｜新增 Filament（U）、ozz-animation（C）、Quaternius 人物與動作庫（U）、Blender IK 約束（U）；VRM 外掛、GSAP、Playwright／FFmpeg、edge-tts／MMS 依實際使用經驗改為 U 並補界線；「人工」改為依當下 Agent 圖形介面能力判斷。

2026-12-19 v1.12 更新｜依實景建築重建及互動式網頁結案經驗補 §2.4：bpy、OpenCV／SciPy、Modly／TRELLIS.2 已用功能及限制，Blender MCP 及攝影測量的證據界線，拆分 Three.js（U）與 three.quarks（C）。

2026-12-19 v1.13 更新｜§2.1 補入兩項 V2 影音技能、台灣繁體中文文案潤飾技能與 OpenMontage 參考文件；記錄公開查閱版本、作者測試與未驗證界線，銜接解說影片工作流及模板。

2026-12-19 v2.0 更新｜新增 §3.1 目標環境的工具及技能盤點、選擇、按需安裝與驗證操作入口；首次使用者可由 Agent 補足必要缺口，保留既有已驗證環境與實際授權、校園限制。

2026-12-19 v2.1 更新｜三項解說技能及 VoxCPM2 完整本機模型依端到端實測更新證據等級；補 audio.cpp 參考逐字稿的模式參數、跨 Agent 直接讀取技能、實際工具執行入口與環境依附性。

2026-12-19 v2.2 更新｜新增 §2.6 動態圖文、簡報動畫與可重用元件的候選技能及指南入口；區分公開參考、單項已用工具及尚未經實測的新整合路線。

2026-12-19 v2.3 更新｜補入指定技術驗證的選型例外及動態整合試作入口，實際技能使用、元件重用、替代方案與品質證據獨立判定。
