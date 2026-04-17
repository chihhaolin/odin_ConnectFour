require_relative 'board'

class Game
  attr_reader :board, :players, :current_player

  def initialize(player1, player2)
    @board = Board.new
    @players = [player1, player2]
    @current_player = @players[0]
  end

  def play
    puts "歡迎來到 Connect Four！"
    loop do
      @board.display
      column = get_valid_input
      
      @board.drop_piece(column, @current_player.token)
      
      if @board.winning_move?(column, @current_player.token)
        @board.display
        puts "恭喜！#{@current_player.name} (#{@current_player.token}) 獲勝了！"
        break
      elsif @board.full?
        @board.display
        puts "棋盤已滿，平局！"
        break
      end
      
      switch_turn
    end
  end

  def switch_turn
    @current_player = (@current_player == @players[0] ? @players[1] : @players[0])
  end

  def get_valid_input
    loop do
      print "#{@current_player.name} (#{@current_player.token}), 請選擇欄位 (1-7): "
      input = gets.chomp
      
      if input.match?(/^[1-7]$/)
        col_idx = input.to_i - 1
        if @board.grid[col_idx].length < 6
          return col_idx
        else
          puts "該欄位已滿，請選擇其他欄位。"
        end
      else
        puts "無效輸入，請輸入 1 到 7 之間的數字。"
      end
    end
  end
end
