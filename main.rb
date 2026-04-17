require_relative 'lib/player'
require_relative 'lib/game'

puts "歡迎來到 Connect Four！"
print "請輸入玩家 1 的名稱: "
name1 = gets.chomp
p1 = Player.new(name1.empty? ? "Player 1" : name1, "🔴")

print "請輸入玩家 2 的名稱: "
name2 = gets.chomp
p2 = Player.new(name2.empty? ? "Player 2" : name2, "🟡")

game = Game.new(p1, p2)
game.play
