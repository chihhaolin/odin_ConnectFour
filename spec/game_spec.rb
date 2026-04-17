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
      # 模擬輸入 "3\n"
      allow(game).to receive(:gets).and_return("3\n")
      # 禁止 puts 輸出到測試終端機
      allow(game).to receive(:puts)
      allow(game).to receive(:print)
      
      expect(game.get_valid_input).to eq(2)
    end
  end
end
