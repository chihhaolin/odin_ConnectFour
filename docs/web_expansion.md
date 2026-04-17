# Connect Four — Web 網頁版擴充設計規格書

本文件概述如何將現有的 Connect Four CLI 遊戲擴充為網頁版應用程式。我們將利用 Ruby 的輕量級框架 **Sinatra** 來處理後端邏輯，並使用原生 HTML/CSS/JS 建立前端介面。

## 1. 核心設計理念

*   **核心重用 (Logic Reuse)**：完全保留 `lib/board.rb` 與 `lib/player.rb` 的邏輯，不修改既有的判定演算法與資料結構。
*   **介面分離 (Decoupling)**：將 `Game` 類別中與 `puts`/`gets` 相關的 CLI 邏輯抽離，改由 Sinatra 的路由 (Routes) 負責控制流程。
*   **狀態管理 (State Management)**：由於 Web 請求是無狀態的 (Stateless)，我們將使用 Sinatra 的 `session` 來儲存當前的遊戲實例。

## 2. 技術棧 (Technology Stack)

*   **後端 (Backend)**: Ruby + Sinatra (輕量級、易於整合現有 Ruby 程式碼)。
*   **前端 (Frontend)**: 
    *   **HTML5**: 定義棋盤結構。
    *   **CSS3**: 處理棋盤視覺、圓形棋子以及落子動畫。
    *   **JavaScript (ES6+)**: 負責發送非同步請求 (Fetch API) 並動態更新 DOM，無需重新整理網頁。
*   **測試 (Testing)**: 繼續使用 RSpec 測試新增的後端路由邏輯。

## 3. 系統架構變更

*   `app.rb`: 新增的 Web 應用進入點。
*   `views/layout.erb`: 共用的 HTML 模板。
*   `views/index.erb`: 遊戲主頁面。
*   `public/style.css`: 棋盤與棋子的樣式。
*   `public/app.js`: 處理點擊欄位、呼叫後端 API 並更新畫面。

## 4. API 路由設計 (API Routes)

| 路由 | 方法 | 功能描述 | 回傳格式 |
|------|------|----------|----------|
| `/` | GET | 顯示首頁並初始化/讀取遊戲狀態 | HTML |
| `/drop` | POST | 玩家點擊欄位落子，傳入 `column` 參數 | JSON (新狀態/勝負結果) |
| `/reset` | POST | 清空棋盤，重新開始遊戲 | JSON (成功訊息) |

## 5. 前端介面設計

*   **棋盤渲染**：使用 CSS Grid 建立一個 7x6 的容器。
*   **互動方式**：在棋盤上方放置 7 個隱形的點擊區域，或直接讓棋盤的「欄 (Column)」可以被點擊。
*   **視覺反饋**：
    *   空位：灰色圓圈。
    *   玩家 1：紅色圓圈 (`🔴`)。
    *   玩家 2：黃色圓圈 (`🟡`)。
    *   勝負揭曉：彈出視窗 (Modal) 或在標題顯示獲勝者。

## 6. 開發步驟 (Task W 系列)

### Task W1: 環境建置
1.  在 `Gemfile` 加入 `sinatra` 與 `sinatra-contrib`。
2.  建立 `app.rb` 並設定 `enable :sessions`。

### Task W2: 後端邏輯封裝
1.  實作 `POST /drop`：
    *   從 session 讀取 `board`。
    *   呼叫 `board.drop_piece`。
    *   檢查 `board.winning_move?`。
    *   將結果包裝成 JSON (包含 `grid`, `current_player`, `winner`, `is_draw`)。

### Task W3: 前端棋盤實作 (HTML/CSS)
1.  建立 `views/index.erb`。
2.  使用 CSS 繪製 7x6 的藍色棋盤架與白色圓孔。

### Task W4: JavaScript 互動
1.  實作點擊事件監聽。
2.  使用 `fetch` 發送落子請求。
3.  接收 JSON 後，動態修改對應棋盤格子 (cell) 的 CSS Class。

## 7. 測試流程 (Web Specific)

*   **後端測試**: 使用 `rack-test` 配合 RSpec 測試 API。
    *   測試 `POST /drop` 是否能正確更新 Session 中的棋盤。
    *   測試連續落子是否能正確觸發獲勝 JSON 回傳。
*   **手動測試**: 確保在瀏覽器中點擊第 1 欄，棋子會落到最底部的圓孔。
