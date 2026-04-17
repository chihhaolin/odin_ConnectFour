# Task 2: 棋盤基礎操作與顯示

## 1. 實作目標
*   初始化 7x6 的棋盤結構 (7 列，每列最多 6 行)。
*   實作落子邏輯 (`drop_piece`)，模擬重力落到底部。
*   實作 CLI 顯示方法 (`display`)。

## 2. 開發步驟
1.  在 `lib/board.rb` 中建立 `Board` 類別。
2.  在 `spec/board_spec.rb` 中撰寫落子邏輯測試。
3.  實作 `drop_piece`：
    *   確認選擇的欄位 (column) 在 0-6 之間。
    *   將 token `push` 到對應的子陣列中。
    *   若該欄長度已滿 (6)，則回傳 `false`。
4.  實作 `display`：
    *   將 Column-based 的陣列轉換成 Row-based 的字串輸出（由上至下顯示）。

## 3. 單元測試 (RSpec)
撰寫 `spec/board_spec.rb`：

```ruby
require 'board'

RSpec.describe Board do
  let(:board) { Board.new }

  describe '#drop_piece' do
    it '將棋子放入指定的欄位' do
      board.drop_piece(0, '🔴')
      expect(board.grid[0].last).to eq('🔴')
    end

    it '棋子會落到底部' do
      board.drop_piece(3, '🔴')
      board.drop_piece(3, '🟡')
      expect(board.grid[3][0]).to eq('🔴')
      expect(board.grid[3][1]).to eq('🟡')
    end

    it '當欄位已滿時回傳 false' do
      6.times { board.drop_piece(0, '🔴') }
      expect(board.drop_piece(0, '🟡')).to be false
    end
  end

  describe '#full?' do
    it '當 42 個位置全滿時回傳 true' do
      7.times { |c| 6.times { board.drop_piece(c, '🔴') } }
      expect(board.full?).to be true
    end
  end
end
```

## 4. 驗證流程
1.  執行 `rspec spec/board_spec.rb`。
2.  逐步實作 `Board` 中的 `grid` 初始化、`drop_piece` 與 `full?` 方法。
3.  確認所有關於落子與滿量檢查的測試皆通過 (Green)。
