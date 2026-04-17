# Connect Four (Ruby CLI)

這是一個使用 Ruby 實作的 Connect Four（四子棋）終端機遊戲。本專案遵循物件導向設計 (OOP) 與測試驅動開發 (TDD) 原則。

![Ruby](https://img.shields.io/badge/ruby-%23CC342D.svg?style=for-the-badge&logo=ruby&logoColor=white)
![RSpec](https://img.shields.io/badge/rspec-%23CC342D.svg?style=for-the-badge&logo=ruby&logoColor=white)

## 遊戲特色

- **重力模擬**：棋盤採用 Column-based 陣列結構，完美模擬棋子因重力落到底部的行為。
- **高效判定**：僅針對最後一次落子點進行局部掃描（垂直、水平、對角線），快速判定勝負。
- **豐富視覺**：在終端機中使用 `🔴` 與 `🟡` 表情符號作為棋子，提供現代化的視覺體驗。
- **完整測試**：包含 13 個 RSpec 測試案例，覆蓋所有核心邏輯。

## 專案結構

- `lib/`: 核心邏輯類別 (`Board`, `Game`, `Player`)。
- `spec/`: RSpec 單元測試。
- `docs/`: 包含遊戲規格、設計文件與開發任務。
- `main.rb`: 遊戲入口檔案。

## 開始遊玩

### 前置需求
- 安裝 Ruby
- 安裝 Bundler (`gem install bundler`)

### 安裝依賴
```bash
bundle install
```

### 執行遊戲
```bash
ruby main.rb
```

### 執行測試
```bash
# 執行所有測試
bundle exec rspec

# 以詳細格式執行測試
bundle exec rspec --format documentation
```

## 開發任務
本專案的開發流程紀錄在 `design_tasks.md` 中，分為四個主要階段：
1. 環境建置與 Player 類別
2. 棋盤基礎操作與顯示
3. 勝利條件判定演算法
4. 遊戲控制器與迴圈整合

---
這是 [The Odin Project](https://www.theodinproject.com/) 的 Ruby 課程專案之一。
