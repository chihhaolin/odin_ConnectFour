# Connect Four (Ruby CLI & Web)

這是一個使用 Ruby 實作的 Connect Four（四子棋）全方位遊戲專案。本專案同時支援 **終端機 (CLI)** 與 **網頁瀏覽器 (Web)** 雙介面，並嚴格遵循物件導向設計 (OOP) 與測試驅動開發 (TDD) 原則。

![Ruby](https://img.shields.io/badge/ruby-%23CC342D.svg?style=for-the-badge&logo=ruby&logoColor=white)
![Sinatra](https://img.shields.io/badge/sinatra-%23000000.svg?style=for-the-badge&logo=ruby&logoColor=white)
![RSpec](https://img.shields.io/badge/rspec-%23CC342D.svg?style=for-the-badge&logo=ruby&logoColor=white)

## 遊戲特色

- **核心邏輯共用**：不論是 CLI 還是 Web，都共用一套由 Ruby 撰寫的高效判定大腦。
- **重力模擬**：棋盤採用 Column-based 陣列結構，完美模擬棋子因重力落到底部的行為。
- **網頁版 (Web Version)**：
    - **Sinatra 後端**：輕量級 Ruby Web 框架，負責管理遊戲 Session 與 API。
    - **非同步通訊 (AJAX)**：使用 Fetch API 進行無重新整理落子，提供流暢的遊戲體驗。
    - **現代化介面**：使用 CSS Grid 與 Flexbox 打造的直觀、美觀的棋盤視覺。
- **終端機版 (CLI Version)**：在終端機中使用 `🔴` 與 `🟡` 表情符號進行快速、經典的對決。
- **完整測試**：包含針對核心邏輯與 Web API 的 RSpec 測試，確保系統穩定性。

## 專案結構

- `lib/`: 核心邏輯類別 (`Board`, `Game`, `Player`)。
- `app.rb`: 網頁版服務進入點 (Sinatra 應用)。
- `views/` & `public/`: 網頁版的前端模板、樣式與腳本。
- `spec/`: 包含核心邏輯測試 (`board_spec.rb`) 與 Web API 測試 (`app_spec.rb`)。
- `docs/`: 包含完整遊戲規格、開發任務與網頁版擴充計畫。
- `main.rb`: 終端機版遊戲入口。

## 開始遊玩

### 前置需求
- 安裝 Ruby
- 安裝 Bundler (`gem install bundler`)

### 安裝依賴
```bash
bundle install
```

### 1. 執行網頁版 (推薦)
啟動 Sinatra 伺服器：
```bash
ruby app.rb
```
接著在瀏覽器造訪 **[http://localhost:4567](http://localhost:4567)** 即可開始遊玩。

### 2. 執行終端機版
在終端機直接對話遊玩：
```bash
ruby main.rb
```

### 3. 執行測試
```bash
# 執行所有測試（核心邏輯與 Web API）
bundle exec rspec --format documentation
```

## 開發任務
本專案的開發流程分為兩大部分：
- **CLI 核心開發**：詳見 [`docs/design_task0.md`](./docs/design_task0.md)。
- **Web 網頁擴充**：詳見 [`docs/design_taskW0.md`](./docs/design_taskW0.md)。

---
這是 [The Odin Project](https://www.theodinproject.com/) 的 Ruby 課程專案之一。
