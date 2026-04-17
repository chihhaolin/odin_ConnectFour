require 'spec_helper'
require 'rack/test'
require_relative '../app'

RSpec.describe 'Connect Four Web App' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  describe 'Task W1: 基礎路由與初始化' do
    it '1. 成功載入首頁' do
      get '/'
      expect(last_response).to be_ok
      expect(last_response.body).to include('Connect Four')
    end

    it '2. 渲染正確數量的棋格 (42 cell)' do
      get '/'
      expect(last_response.body.scan(/class="cell"/).size).to eq(42)
    end

    it '3. 包含重新開始按鈕' do
      get '/'
      expect(last_response.body).to include('id="reset-btn"')
    end
  end

  describe 'Task W2: 遊戲 API (Drop & Reset)' do
    before do
      # 確保每次測試前都有初始化
      get '/'
    end

    it '1. 落子成功後回傳正確的 JSON 結構' do
      post '/drop', { col: 3 }
      expect(last_response).to be_ok
      json = JSON.parse(last_response.body)
      expect(json['status']).to eq('success')
      expect(json['grid'][3]).to include('🔴')
      expect(json['current_player']).to eq('Player 2')
    end

    it '2. 欄位滿時回傳 HTTP 400 錯誤' do
      6.times { post '/drop', { col: 0 } }
      post '/drop', { col: 0 }
      expect(last_response.status).to eq(400)
      json = JSON.parse(last_response.body)
      expect(json['status']).to eq('error')
    end

    it '3. 達成垂直連線時判定獲勝' do
      # P1: col 0, P2: col 1
      # P1: col 0, P2: col 1
      # P1: col 0, P2: col 1
      # P1: col 0 (Win)
      post '/drop', { col: 0 } # P1
      post '/drop', { col: 1 } # P2
      post '/drop', { col: 0 } # P1
      post '/drop', { col: 1 } # P2
      post '/drop', { col: 0 } # P1
      post '/drop', { col: 1 } # P2
      post '/drop', { col: 0 } # P1 Wins
      
      json = JSON.parse(last_response.body)
      expect(json['winner']).to eq('Player 1')
      expect(json['game_over']).to be true
    end

    it '4. Reset 應清空狀態' do
      post '/drop', { col: 0 }
      post '/reset'
      expect(last_response).to be_ok
      
      # 再次訪問首頁應為空棋盤
      get '/'
      expect(last_response.body.scan(/class="cell red"/).size).to eq(0)
    end
  end
end
