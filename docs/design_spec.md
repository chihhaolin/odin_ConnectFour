# Connect Four — 系統設計規格書 (Design Spec)

基於 `docs/target.md` 提供的規格，本文件概述 Connect Four 遊戲的系統架構、核心類別、資料結構與開發計畫。本專案將採用 Ruby 語言進行開發，並遵循物件導向設計 (OOP) 原則與測試驅動開發 (TDD) 流程。

## 1. 系統架構 (System Architecture)

系統將分為幾個核心物件，負責不同的領域邏輯：
*   **Game (遊戲控制)**：負責管理遊戲流程（Game Loop）、玩家回合切換、判定勝負與平局狀態，以及與使用者的命令列互動 (CLI)。
*   **Board (棋盤)**：負責維護 7x6 的棋盤狀態、處理「重力落子」邏輯，以及提供檢查是否連成四子的演算法。
*   **Player (玩家)**：儲存玩家的名稱與代表的棋子符號（或顏色）。

## 2. 核心類別與職責 (Core Classes & Responsibilities)

### `Player` 類別
*   **屬性**:
    *   `name` (String): 玩家名稱 (例如 "Player 1", "Player 2")。
    *   `token` (String): 棋子符號，例如 `'🔴'` (紅) 或 `'🟡'` (黃)。
*   **行為**:
    *   單純作為資料物件（Data Object），無複雜邏輯。

### `Board` 類別
*   **屬性**:
    *   `grid` (Array): 儲存棋盤狀態的核心資料結構。
*   **行為**:
    *   `drop_piece(column, token)`: 處理落子邏輯。將 `token` 放入指定的 `column`。若該列已滿（6個），則回傳 `false` 或拋出錯誤。
    *   `full?`: 檢查棋盤是否已滿（用於判定平局）。
    *   `winning_move?(column, row, token)`: 檢查最後一次落子是否達成連線四子的勝利條件。
    *   `display`: 將目前棋盤狀態格式化為字串並輸出至終端機。

### `Game` 類別
*   **屬性**:
    *   `board` (Board): 棋盤實例。
    *   `players` (Array): 包含兩位 `Player` 實例的陣列。
    *   `current_player` (Player): 指向目前回合的玩家。
*   **行為**:
    *   `play`: 遊戲主迴圈。
    *   `switch_turn`: 切換 `current_player`。
    *   `get_valid_input`: 處理玩家輸入，確保輸入的是 1-7 的有效且未滿的欄位。
    *   `game_over?`: 判斷遊戲是否因為勝利或平局而結束。

## 3. 資料結構設計 (Data Structures)

### 棋盤 (Grid)
為了完美契合「重力落子」的物理特性，`grid` 將不採用傳統的 `6x7` 陣列，而是採用 **7 個欄位 (Columns) 組成的陣列**：

```ruby
@grid = Array.new(7) { [] }
```

*   **索引 0~6** 代表第 1 到第 7 欄。
*   每個子陣列代表該欄位的棋子。一開始為空陣列 `[]`。
*   **落子 (Drop Piece)**: 當玩家選擇欄位 `col` 時，只需執行 `@grid[col].push(token)`。這自然模擬了棋子堆疊在最底部的行爲。
*   **滿欄檢查**: 若 `@grid[col].length == 6`，則表示該欄已滿。

## 4. 核心演算法 (Core Algorithms)

### 勝利判定 (Win Checking)
為了提高效率，我們不需要每次都掃描整個棋盤。只需要在每次落子後，以**最新落子的座標 `(col, row)` 為中心**，向四個方向（橫向、縱向、左斜、右斜）檢查是否有連續 4 個相同的 `token`。

*   **座標對應**: 最新落子的欄位是 `col`，其列數 `row` 則是 `@grid[col].length - 1`。
*   **檢查方向**:
    1.  **垂直 (Vertical)**: 檢查該 `col` 陣列的最上方 4 個元素。
    2.  **水平 (Horizontal)**: 固定 `row`，在所有 `col` (0..6) 中尋找連續 4 個 `token`。
    3.  **正斜線 (Diagonal /)**: 往左下與右上延伸檢查。
    4.  **反斜線 (Diagonal \)**: 往左上與右下延伸檢查。

## 5. 使用者介面 (CLI UI)

終端機輸出範例：
```text
  1   2   3   4   5   6   7
|   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |
|   |   | 🔴 |   |   |   |   |
|   |   | 🟡 | 🔴 |   |   |   |
| 🟡 |   | 🟡 | 🔴 | 🔴 |   |   |
-----------------------------

Player 1 (🔴), 請選擇欄位 (1-7):
```
*(實作時需要將 column array 轉換為 row-based 的輸出格式，從最高列 row 5 往下印到 row 0)*

## 6. 測試策略 (Testing Strategy - RSpec)

*   **Board 測試**:
    *   測試初始狀態應為空。
    *   測試 `drop_piece` 能正確把棋子放入欄位。
    *   測試欄位滿時無法繼續落子。
    *   針對水平、垂直、兩種斜線的勝利條件撰寫獨立測試案例。
*   **Game 測試**:
    *   測試玩家輪替邏輯 (`switch_turn`)。
    *   利用 mock 輸入來測試無效輸入的處理。
    *   模擬完整對局以驗證遊戲結束狀態（勝利與平手）。

## 7. 開發步驟 (Development Roadmap)

1.  **專案初始化**: 建立 `Gemfile`，安裝 `rspec`，建立目錄結構 (`lib/`, `spec/`)。
2.  **Board 實作 (TDD)**:
    *   先寫棋盤初始化與狀態讀取測試。
    *   實作落子與重力邏輯。
    *   實作 CLI 顯示方法。
    *   實作 4 種勝利判定的邏輯。
3.  **Player 實作**: 簡單的資料類別。
4.  **Game 實作**:
    *   組裝 Board 與 Player。
    *   實作遊戲迴圈 (Game Loop) 與輸入驗證。
5.  **整合測試與遊玩**: 實際在終端機執行遊戲，確認體驗順暢。
