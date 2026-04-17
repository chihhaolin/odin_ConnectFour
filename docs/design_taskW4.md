# Task W4: JavaScript 互動與動態更新

## 1. 實作目標
*   實作點擊處理邏輯。
*   使用 `fetch` 呼叫 API 並非同步更新 UI。
*   處理遊戲結束狀態與重新開始按鈕。

## 2. 開發步驟
1.  **實作前端事件監聽**: 
    *   `public/app.js`: 監聽所有 `.column` 的點擊。
    *   獲取其數據屬性 (如 `data-col="3"`)。
2.  **串接後端 API**: 
    *   發送 `fetch('/drop', ...)` 請求。
    *   接收 JSON response。
3.  **UI 動態更新邏輯**: 
    *   遍歷 `json.grid`。
    *   根據內容替 cell 加上 `red` 或 `yellow` 類別。
    *   若 `json.game_over` 為真，顯示獲勝者名稱並停用棋盤。

## 3. 整合與手動測試流程 (Manual & Integration Testing)
雖然 RSpec 不直接測試瀏覽器 JS，但我們可以建立「整合檢測清單」。

### 3.1 詳細整合檢測 (Integration Checklist)
| 測試項目 | 預期行為 | 檢測方式 |
|----------|----------|----------|
| 點擊第一欄 | 網頁「未重新整理」，第一欄最下方出現紅色圓圈 | Network 面板檢查 XHR 請求 |
| 連續點擊兩次 | 出現一紅一黃 | 檢查 DOM 結構中的 `.red` 與 `.yellow` |
| 點擊已滿欄位 | 畫面提示「該欄位已滿」，且顏色沒變 | 檢查 console 訊息 |
| 達成獲勝條件 | 顯示獲勝訊息，且所有棋欄無法再點擊 | 驗證 `pointer-events: none` 狀態 |

### 3.2 強化 RSpec 測試 (API 合約驗證)
我們在 `spec/app_spec.rb` 增加對 JSON 鍵值的完整性檢查，確保 JS 能讀到正確欄位：

```ruby
describe 'JavaScript API 合約驗證' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  it '1. 回傳 JSON 應包含所有必要的鍵值' do
    post '/drop', { col: 3 }
    json = JSON.parse(last_response.body)
    
    # 這些鍵值是 app.js 更新 UI 必須依賴的
    expect(json).to have_key('grid')
    expect(json).to have_key('current_player')
    expect(json).to have_key('game_over')
    expect(json).to have_key('winner')
    expect(json).to have_key('status')
  end
end
```

## 4. 驗證流程
1.  **整合測試**: 開啟瀏覽器，點擊欄位，確認沒有發生任何 Error 或重新整理頁面。
2.  **相容性測試**: 確認 Safari, Chrome, Firefox 下棋盤顯示一致。
3.  **最後檢查**: 確保在 JavaScript 發生問題（例如斷網）時，前端能優雅地顯示錯誤訊息。
