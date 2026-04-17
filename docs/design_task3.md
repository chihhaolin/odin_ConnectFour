# Task 3: 勝利條件判定 (Win Conditions)

## 1. 實作目標
*   實作 `winning_move?(col, token)` 檢查是否有人獲勝。
*   需要處理四種方向：垂直、水平、正斜線、反斜線。

## 2. 開發步驟
1.  在 `Board` 類別中新增 `winning_move?(col, token)`。
2.  實作 `vertical_win?(col, token)`：在該欄中檢查連續 4 個 token。
3.  實作 `horizontal_win?(row, token)`：橫向檢查所有欄位在特定列的狀態。
4.  實作 `diagonal_win?`：檢查對角線連線。
5.  在 `spec/board_spec.rb` 中新增各種勝利狀態的測試案例。

## 3. 單元測試 (RSpec)
撰寫 `spec/board_spec.rb` 中的勝利條件章節：

```ruby
describe '#winning_move?' do
  it '達成垂直四連線時回傳 true' do
    3.times { board.drop_piece(0, '🔴') }
    board.drop_piece(0, '🔴')
    expect(board.winning_move?(0, '🔴')).to be true
  end

  it '達成水平四連線時回傳 true' do
    board.drop_piece(0, '🟡')
    board.drop_piece(1, '🟡')
    board.drop_piece(2, '🟡')
    board.drop_piece(3, '🟡')
    expect(board.winning_move?(3, '🟡')).to be true
  end

  it '達成正斜線 (/) 四連線時回傳 true' do
    # 建立斜線結構：(0,0), (1,1), (2,2), (3,3)
    board.drop_piece(0, '🔴') # (0,0)
    
    board.drop_piece(1, '🟡')
    board.drop_piece(1, '🔴') # (1,1)
    
    board.drop_piece(2, '🟡'); board.drop_piece(2, '🟡')
    board.drop_piece(2, '🔴') # (2,2)
    
    board.drop_piece(3, '🟡'); board.drop_piece(3, '🟡'); board.drop_piece(3, '🟡')
    board.drop_piece(3, '🔴') # (3,3)
    
    expect(board.winning_move?(3, '🔴')).to be true
  end
end
```

## 4. 驗證流程
1.  執行 `rspec spec/board_spec.rb`。
2.  逐一實作四個方向的判定邏輯。
3.  確認所有勝利情境測試均通過。
