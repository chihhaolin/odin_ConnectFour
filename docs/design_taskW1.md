# Task W1: Sinatra 環境建置與基礎路由

## 1. 實作目標
*   建立具備 Session 支援的 Sinatra 應用程式。
*   實作 `GET /` 路由，確保遊戲環境正確初始化。

## 2. 開發步驟
1.  **環境配置**: 在 `Gemfile` 加入 `sinatra` 與 `rack-test`。
2.  **建立應用程式**: 在 `app.rb` 中使用 `enable :sessions` 並設定 `session_secret`。
3.  **實作首頁路由**: 
    *   檢查 `session[:game]` 是否存在。
    *   若無，則初始化兩個 `Player` 與一個 `Board`。
4.  **建立模板**: 建立 `views/layout.erb` 與 `views/index.erb`。

## 3. 詳細單元測試 (spec/app_spec.rb)
我們使用 `rack-test` 來模擬瀏覽器請求並檢查伺服器回應。

```ruby
require 'spec_helper'
require 'rack/test'
require_relative '../app'

RSpec.describe 'Connect Four Web App - Base' do
  include Rack::Test::Methods

  def app
    # 讓測試知道要測試哪個 Sinatra 應用
    Sinatra::Application
  end

  describe 'GET /' do
    it '1. 成功回傳 200 OK 狀態碼' do
      get '/'
      expect(last_response).to be_ok
    end

    it '2. 渲染正確的標題與遊戲名稱' do
      get '/'
      expect(last_response.body).to include('Connect Four')
      expect(last_response.body).to include('玩家 1 (🔴)')
    end

    it '3. 正確初始化 Session 狀態' do
      # 第一次訪問後，檢查 session 是否包含了遊戲物件
      get '/'
      # 注意：Sinatra 的 session 在測試中需要透過 rack-test 的 env 存取
      # 或者檢查 body 中是否顯示了空的棋盤（42 個空位）
      expect(last_response.body.scan(/class="cell"/).size).to eq(42)
    end
  end
end
```

## 4. 驗證流程
1.  **Red**: 執行 `rspec spec/app_spec.rb`，應看到 `LoadError` 或 `404 Not Found`。
2.  **Green**: 實作 `app.rb` 並新增 `views/index.erb`。
3.  **Refactor**: 整理 `app.rb` 中的初始化邏輯，確保程式碼簡潔。
4.  **手動測試**: 啟動 `ruby app.rb`，確認瀏覽器能顯示 42 個棋格。
