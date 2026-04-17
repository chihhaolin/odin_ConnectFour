# Task W3: 前端棋盤 UI 渲染

## 1. 實作目標
*   實作具備 7x6 規格的 HTML 棋盤與標題顯示。
*   設計 CSS Flex/Grid 佈局，使棋盤在不同螢幕尺寸下保持正確比例。
*   確保後端渲染的初盤能被 RSpec 正確驗證。

## 2. 開發步驟
1.  **實作佈局**: 
    *   `views/layout.erb`: 引入 `public/style.css` 並提供 `yield` 內容。
    *   `views/index.erb`: 使用 `each_with_index` 指令生成 7 個 `column` 與每個 column 內 6 個 `cell`。
2.  **設計樣式**: 
    *   `.board` 使用 `grid-template-columns: repeat(7, 1fr);`。
    *   `.cell` 必須有固定類別名稱，以便 JS 與 RSpec 查找。

## 3. 詳細 DOM 結構測試 (spec/view_spec.rb)
我們可以測試 `last_response.body` 中的 HTML 是否符合規範。

```ruby
RSpec.describe 'Connect Four Web App - View' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  describe '首頁 UI 渲染' do
    before { get '/' }

    it '1. 包含核心容器 .board' do
      expect(last_response.body).to include('class="board"')
    end

    it '2. 渲染正確數量的欄位 (7 個 col)' do
      # 尋找 col- 開頭的數據屬性或 class
      expect(last_response.body.scan(/class="column"/).size).to eq(7)
    end

    it '3. 每欄應有 6 個 cell' do
      # 總共應有 42 個 cell
      expect(last_response.body.scan(/class="cell"/).size).to eq(42)
    end

    it '4. 必須存在重新開始按鈕' do
      expect(last_response.body).to include('id="reset-btn"')
    end

    it '5. 測試靜態資源連結' do
      # 檢查是否引入了正確的 CSS 與 JS 檔案
      expect(last_response.body).to include('href="/style.css"')
      expect(last_response.body).to include('src="/app.js"')
    end
  end
end
```

## 4. 驗證流程
1.  **Red**: 撰寫視圖測試，這能確保之後改動介面時，基本的欄位數量與類別名稱不被破壞。
2.  **CSS 檢測**: 啟動伺服器，檢查在 Chrome DevTools 中每一格 (Cell) 是否都是 1:1 的圓形比例。
3.  **UI 斷言**: 即使沒有 Javascript，基本的棋盤 HTML 結構也必須完整。
