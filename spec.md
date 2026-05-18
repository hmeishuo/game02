# game02 跑酷遊戲規格書（v2）

## 1. 專案目標

開發一款 iOS 橫向捲軸跑酷遊戲（SwiftUI + Swift），主角為貓咪或狗狗，具備可愛俏皮風格、直覺操作與可持續擴充的 MVVM 架構。

本版文件同步反映「目前已完成功能」與「下一階段新增需求」。

## 2. 目前完成範圍（As-Is）

- 已完成 MVVM 分層與拆檔
- 已完成三態流程：`menu -> playing -> gameOver`
- 已完成單跳、重力、地面落地判定
- 已完成隨機障礙生成（3 種）
- 已完成碰撞檢測（含 hitbox 縮小優化）
- 已完成分數與最高分（UserDefaults）
- 已完成基礎可愛風格 UI（角色選擇、HUD、結算）

## 3. 最新玩法調校紀錄（已套用）

### 3.1 跳躍參數

- `jumpVelocity = 580`
- `gravity = 1650`

目的：提高可跨越性，避免跳太矮導致不可玩。

### 3.2 碰撞判定優化

- 玩家碰撞框：`rawPlayerFrame.insetBy(dx: 10, dy: 8)`
- 障礙碰撞框：`rawObstacleFrame.insetBy(dx: 6, dy: 6)`

目的：避免「視覺上已越過但仍被判撞到」的不公平體驗。

## 4. 完整 MVVM 架構（To-Be 持續沿用）

## 4.1 檔案結構

- `Models/`
  - `GameState.swift`
  - `PlayerCharacter.swift`
  - `Obstacle.swift`
  - `ScoreRecord.swift`
- `ViewModels/`
  - `GameViewModel.swift`
- `Services/`
  - `CollisionService.swift`
  - `ObstacleGenerator.swift`
  - `ScoreService.swift`
- `Views/`
  - `RootGameView.swift`
  - `MenuView.swift`
  - `GamePlayView.swift`
  - `PlayerView.swift`
  - `ObstacleView.swift`
  - `HUDView.swift`
  - `GameOverView.swift`
- `ContentView.swift`（入口）

## 4.2 分層責任

- Model：純資料結構與型別定義，不含 UI 與流程控制
- ViewModel：遊戲主循環、物理、障礙更新、碰撞觸發、計分、狀態切換
- Service：可替換的領域邏輯（碰撞、障礙生成、分數持久化）
- View：畫面渲染與使用者互動事件傳遞，不直接保存遊戲規則

## 4.3 資料流

1. `RootGameView` 建立 `@StateObject GameViewModel`
2. 子 View 透過 `@ObservedObject` 訂閱狀態
3. `GamePlayView` 以 `TimelineView` 驅動 `update(deltaTime:)`
4. `GameViewModel` 更新狀態後由 SwiftUI 自動重繪

## 5. 新增需求（本次更新重點）

## 5.1 背景音樂（BGM）

- 遊戲需加入背景音樂，至少含：
  - 主選單 BGM
  - 遊戲中 BGM（可與主選單相同，第一版可共用）
- 需提供「音樂開/關」切換（預設開啟）
- 進入 `gameOver` 時維持 BGM 或降音量，二擇一（實作時確認）
- 技術建議：`AVAudioPlayer`（循環播放）

## 5.2 多語系介面（繁中 / 英文）

- 支援語言：
  - `zh-Hant`（繁體中文）
  - `en`（英文）
- 選單需提供語言切換
- 需涵蓋至少以下文案：
  - 遊戲標題
  - 開始按鈕
  - 分數/最高分
  - Game Over 文案
  - 重玩/返回選單
- 技術建議：`Localizable.strings` + 語言設定儲存（UserDefaults）

## 5.3 視覺升級：更活潑、更可愛

- 色彩策略改為高明度活潑色盤，避免灰暗或過度單調
- 建議主色盤：
  - 天空藍 `#6EC8FF`
  - 蜜桃橘 `#FFB36B`
  - 糖果粉 `#FF8CC8`
  - 草地綠 `#7ED97A`
  - 奶油黃 `#FFE27A`
- UI 造型：圓角膠囊按鈕、柔和陰影、角色卡片強化
- 文案語氣維持可愛俏皮（中英各一套）

## 6. 功能需求（更新後）

- 角色選擇：貓咪/狗狗
- 核心操作：點擊跳躍，落地前不可連跳
- 障礙系統：隨機生成、速度隨時間提高
- 碰撞系統：縮小 hitbox 的公平判定
- 計分系統：生存時間 + 越障加分 + 最高分
- 音效系統：BGM 播放與開關
- 語系系統：中英切換與保存偏好
- 風格系統：活潑配色與可愛化 UI

## 7. 非功能需求

- 架構可維護：持續遵守 MVVM 單一職責
- 效能目標：遊戲體感流暢（60 FPS 等級）
- 可測試性：服務層與 ViewModel 規則可單元測試
- 可擴充性：可新增障礙種、角色皮膚、更多語系

## 8. 下一階段實作切分

### Phase A：音樂與語系

- 新增 `AudioService`（BGM 播放/停止/開關）
- 新增語言設定與 `Localizable.strings`（zh-Hant / en）
- Menu 加入語言選單與音樂開關

### Phase B：視覺可愛化升級

- 全畫面色彩改版為活潑色盤
- 按鈕、卡片、HUD、GameOver 視覺一致化
- 中英文可愛語氣文案完善

### Phase C：手感微調與驗收

- 依實機手感調整跳躍與障礙參數
- 驗證「可完整越障」與碰撞公平性
- 完成最終驗收清單

## 9. 驗收標準（更新版）

- 玩家可在選單中：
  - 選擇貓/狗
  - 切換中文/英文
  - 切換背景音樂開關
- 遊戲中可穩定跳過所有基礎障礙（非不可能關）
- 視覺上跳過障礙時，不會頻繁出現誤判碰撞
- 分數與最高分顯示正確，最高分可跨局保留
- 中英文文案皆完整且語氣一致可愛
- 整體配色與畫面風格達成「更活潑、更可愛」

## 10. 待你確認

1. BGM 是否要區分「選單曲」與「遊戲曲」兩首？
2. `gameOver` 是否要加入短音效（撞擊音）？
3. 語言切換要即時生效，還是下局生效即可？
4. 是否要在 HUD 顯示目前語言（例如 `EN` / `中`）？
