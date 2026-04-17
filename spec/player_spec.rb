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
