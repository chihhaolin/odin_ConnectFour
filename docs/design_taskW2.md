# Task W2: 落子與勝負判定 API

## 1. 實作目標
*   實作 `POST /drop` 與 `POST /reset` 路由。
*   提供非同步請求所需的 JSON 回傳，包含所有棋盤狀態與勝負判定。

## 2. 開發步驟
1.  **實作 `/drop`**:
    *   接收 `col` 參數 (0-6)。
    *   呼叫 `board.drop_piece`，若回傳 `false` (如欄位已滿)，則傳回 `400 Bad Request` 與錯誤 JSON。
    *   若成功，檢查 `winning_move?` 並建構 JSON 回應。
2.  **實作 `/reset`**: 
    *   清空 `session` 並重導向或回傳成功 JSON。
3.  **整合 API**: 引入 `json` 套件來格式化回傳內容。

## 3. 詳細單元測試 (spec/app_spec.rb)
我們需要模擬多次連續請求來測試勝負判定。

```ruby
require 'json'

RSpec.describe 'Connect Four Web App - Game API' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  describe 'POST /drop' do
    it '1. 當落子合法時，回傳成功 JSON 與更新後的 grid' do
      post '/drop', { col: 3 }
      expect(last_response).to be_ok
      
      json = JSON.parse(last_response.body)
      expect(json['status']).to eq('success')
      expect(json['grid'][3]).to include('🔴') # 預設玩家 1 符號
      expect(json['current_player']).to eq('Player 2') # 自動輪替
    end

    it '2. 當欄位已滿時，回傳錯誤與 HTTP 400' do
      6.times { post '/drop', { col: 0 } } # 先放滿一列
      post '/drop', { col: 0 } # 第七次
      
      expect(last_response.status).to eq(400)
      json = JSON.parse(last_response.body)
      expect(json['error']).to include('已滿')
    end

    it '3. 連續落子達成垂直連線，應判定獲勝' do
      # 手動在同一列落子 4 次
      3.times { 
        post '/drop', { col: 1 } # P1
        post '/drop', { col: 2 } # P2
      }
      post '/drop', { col: 1 } # P1 第 4 次在 col 1 落子
      
      json = JSON.parse(last_response.body)
      expect(json['winner']).to eq('Player 1')
      expect(json['game_over']).to be true
    end

    it '4. 達成平局時的回傳' do
      # 此處建議撰寫一個輔助函式模擬塞滿棋盤
      # 驗證 json['draw'] 是否為 true
    end
  end

  describe 'POST /reset' do
    it '1. 清空棋盤狀態' do
      post '/drop', { col: 0 }
      post '/reset'
      get '/' # 重新載入首頁
      # 驗證棋盤應重新變回 42 個空位
      expect(last_response.body.scan(/class="cell"/).size).to eq(42)
    end
  end
end
```

## 4. 驗證流程
1.  **測試驅動**: 先寫下獲勝條件測試，然後在 `app.rb` 中完善 API 回傳值。
2.  **狀態驗證**: 使用 `post` 指令，每次檢查 `json['current_player']` 是否正確輪動。
3.  **邊界測試**: 手動測試非法輸入 (如 `col=99` 或 `col=abc`)。
