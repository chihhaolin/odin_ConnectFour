# Task 1: 專案初始化與 Player 類別

## 1. 實作目標
*   設定 Ruby 開發環境與 RSpec 測試框架。
*   實作簡單的 `Player` 類別用來儲存玩家資訊。

## 2. 開發步驟
1.  建立 `Gemfile` 並加入 `rspec`。
2.  執行 `bundle install` 並初始化 rspec (`rspec --init`)。
3.  在 `lib/player.rb` 中建立 `Player` 類別。
4.  在 `spec/player_spec.rb` 中撰寫單元測試。

## 3. 單元測試 (RSpec)
撰寫 `spec/player_spec.rb`：

```ruby
require 'player'

RSpec.describe Player do
  describe '#initialize' do
    it '儲存玩家名稱與代表符號' do
      player = Player.new('Alice', '🔴')
      expect(player.name).to eq('Alice')
      expect(player.token).to eq('🔴')
    end
  end
end
```

## 4. 驗證流程
1.  執行 `rspec spec/player_spec.rb`。
2.  確認測試失敗 (Red)。
3.  實作 `Player` 類別程式碼。
4.  再次執行測試，確認通過 (Green)。
