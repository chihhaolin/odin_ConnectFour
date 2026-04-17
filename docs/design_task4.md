# Task 4: 遊戲控制器與遊戲迴圈

## 1. 實作目標
*   實作 `Game` 類別管理兩個 `Player` 與一個 `Board`。
*   實作遊戲主迴圈：獲取輸入、更新棋盤、檢查結果、輪替玩家。
*   實作錯誤處理（欄位已滿、輸入無效等）。

## 2. 開發步驟
1.  建立 `lib/game.rb`。
2.  在 `spec/game_spec.rb` 中模擬玩家切換與輸入流程。
3.  實作 `play` 方法：
    *   `while !game_over?` 迴圈。
    *   取得玩家輸入 (1-7)，並轉換成 array index (0-6)。
    *   若輸入無效，提示錯誤並重複獲取。
    *   執行 `drop_piece`。
    *   檢查 `winning_move?` 或 `full?` (平局)。
    *   若未結束，執行 `switch_turn`。
4.  建立啟動檔案 `main.rb` 實例化 `Game` 並執行 `game.play`。

## 3. 單元測試 (RSpec)
撰寫 `spec/game_spec.rb`：

```ruby
require 'game'

RSpec.describe Game do
  let(:player1) { double('Player', name: 'P1', token: '🔴') }
  let(:player2) { double('Player', name: 'P2', token: '🟡') }
  let(:game) { Game.new(player1, player2) }

  describe '#switch_turn' do
    it '在兩個玩家之間正確輪替' do
      expect(game.current_player).to eq(player1)
      game.switch_turn
      expect(game.current_player).to eq(player2)
      game.switch_turn
      expect(game.current_player).to eq(player1)
    end
  end

  describe '#get_valid_input' do
    it '當輸入 1-7 且欄位未滿時回傳正確的 index' do
      allow(game).to receive(:gets).and_return("3\n")
      expect(game.get_valid_input).to eq(2)
    end
  end
end
```

## 4. 驗證流程
1.  執行 `rspec spec/game_spec.rb`。
2.  實作玩家管理與輸入驗證邏輯。
3.  建立 `main.rb` 並親自遊玩一局，確認流程順暢、顯示正確且能判定勝負。
