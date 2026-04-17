# Connect Four — 網頁版開發計畫總覽 (Web Expansion Roadmap)

本文件摘要了將 Connect Four 從 CLI 擴充至網頁版的開發階段與核心邏輯。我們將採用 **Ruby + Sinatra** 作為後端框架，並結合 **Vanilla JS** 與 **RSpec (Rack-Test)** 進行開發與測試。

---

## 核心設計理念 (Web Design Philosophy)

1.  **邏輯完全重用 (Logic Reuse)**：後端完全重用 `lib/board.rb` 與 `lib/player.rb` 的核心邏輯，不因介面改變而修改判定演算法。
2.  **前後端解耦 (Decoupling)**：後端 Sinatra 僅負責處理請求與回傳 JSON 狀態；前端 JavaScript 負責 DOM 更新與視覺表現。
3.  **測試驅動 (TDD for Web)**：利用 `rack-test` 模擬瀏覽器行為，確保在沒有開啟瀏覽器的情況下也能驗證 API 與 Session 狀態。

---

## 開發階段摘要 (Web Development Phases)

本擴充計畫分為以下四個任務，建議按順序執行：

### [Task W1: Sinatra 環境建置與基礎路由](./design_taskW1.md)
*   **重點**：建立具備 Session 支援的 Sinatra 應用程式，實作 `GET /` 首頁路由。
*   **驗證**：確保首頁能正確初始化遊戲狀態並渲染出 42 個棋格容器。

### [Task W2: 落子與勝負判定 API](./design_taskW2.md)
*   **重點**：實作 `POST /drop` 非同步請求介面，回傳包含 `grid`、`winner` 與 `game_over` 狀態的 JSON。
*   **驗證**：透過 RSpec 模擬連續落子請求，驗證 API 合約 (JSON Contract) 的完整性。

### [Task W3: 前端棋盤 UI 渲染](./design_taskW3.md)
*   **重點**：使用 CSS Grid 建立 7x6 棋盤骨架，設計圓形棋孔與棋子顏色樣式。
*   **驗證**：檢查 HTML 結構是否包含正確數量的 `.column` 與 `.cell`，確保靜態資源連結正確。

### [Task W4: JavaScript 互動與動態更新](./design_taskW4.md)
*   **重點**：使用 `fetch` API 串接後端落子路由，動態更新 DOM 類別以顯示棋子與勝負訊息。
*   **驗證**：執行整合檢測清單（包含點擊反應、玩家輪替、獲勝鎖定等手動測試案例）。

---

## 網頁版測試矩陣 (Testing Matrix)

| 任務 | 測試類型 | 關鍵檢查點 |
| :--- | :--- | :--- |
| **W1** | Integration | HTTP 200, Session Initialization |
| **W2** | API / JSON | JSON Schema, Win Condition logic via POST |
| **W3** | View / DOM | CSS Grid layout, HTML element counts |
| **W4** | Manual / Integration | Non-refresh UI updates, Win modal/message |

---

## 如何開始開發？

1.  閱讀 `docs/web_expansion.md` 了解詳細設計架構。
2.  依序開啟 `docs/design_taskW1.md` 到 `docs/design_taskW4.md`。
3.  建議優先完成 **Task W1 & W2** 的後端 API 與測試，再進行 **W3 & W4** 的前端視覺開發。
