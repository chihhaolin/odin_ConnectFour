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

    it '當棋盤未滿時回傳 false' do
      expect(board.full?).to be false
    end
  end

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

    it '達成反斜線 (\) 四連線時回傳 true' do
      # 建立斜線結構：(0,3), (1,2), (2,1), (3,0)
      board.drop_piece(0, '🟡'); board.drop_piece(0, '🟡'); board.drop_piece(0, '🟡')
      board.drop_piece(0, '🔴') # (0,3)

      board.drop_piece(1, '🟡'); board.drop_piece(1, '🟡')
      board.drop_piece(1, '🔴') # (1,2)

      board.drop_piece(2, '🟡')
      board.drop_piece(2, '🔴') # (2,1)

      board.drop_piece(3, '🔴') # (3,0)

      expect(board.winning_move?(3, '🔴')).to be true
    end

    it '未達成連線時回傳 false' do
      board.drop_piece(0, '🔴')
      expect(board.winning_move?(0, '🔴')).to be false
    end
  end
end
