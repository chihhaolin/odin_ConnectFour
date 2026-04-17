class Board
  attr_reader :grid

  def initialize
    @grid = Array.new(7) { [] }
  end

  def drop_piece(column, token)
    return false if column < 0 || column > 6 || @grid[column].length >= 6
    
    @grid[column].push(token)
    true
  end

  def full?
    @grid.all? { |column| column.length == 6 }
  end

  def winning_move?(column, token)
    row = @grid[column].length - 1
    
    vertical_win?(column, row, token) ||
      horizontal_win?(column, row, token) ||
      diagonal_right_win?(column, row, token) ||
      diagonal_left_win?(column, row, token)
  end

  def display
    puts "\n  1   2   3   4   5   6   7"
    5.downto(0) do |row_idx|
      print "|"
      @grid.each do |column|
        token = column[row_idx] || "  "
        print " #{token}|"
      end
      puts
    end
    puts "-----------------------------\n"
  end

  private

  def vertical_win?(col, row, token)
    return false if row < 3
    
    @grid[col][row-3..row].all? { |t| t == token }
  end

  def horizontal_win?(col, row, token)
    count = 0
    (0..6).each do |c|
      if @grid[c][row] == token
        count += 1
        return true if count == 4
      else
        count = 0
      end
    end
    false
  end

  def diagonal_right_win?(col, row, token)
    # 檢查 / 方向 (左下到右上)
    count = 0
    # 找出起點 (往左下延伸直到邊界)
    curr_c, curr_r = col, row
    while curr_c > 0 && curr_r > 0
      curr_c -= 1
      curr_r -= 1
    end

    # 從起點往右上檢查
    while curr_c <= 6 && curr_r <= 5
      if @grid[curr_c][curr_r] == token
        count += 1
        return true if count == 4
      else
        count = 0
      end
      curr_c += 1
      curr_r += 1
    end
    false
  end

  def diagonal_left_win?(col, row, token)
    # 檢查 \ 方向 (左上到右下)
    count = 0
    # 找出起點 (往左上延伸直到邊界)
    curr_c, curr_r = col, row
    while curr_c > 0 && curr_r < 5
      curr_c -= 1
      curr_r += 1
    end

    # 從起點往右下檢查
    while curr_c <= 6 && curr_r >= 0
      if @grid[curr_c][curr_r] == token
        count += 1
        return true if count == 4
      else
        count = 0
      end
      curr_c += 1
      curr_r -= 1
    end
    false
  end
end
