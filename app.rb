require 'sinatra'
require 'sinatra/reloader' if development?
require 'json'
require_relative 'lib/board'
require_relative 'lib/player'

enable :sessions
set :session_secret, 'connect_four_secret_super_secure_and_very_long_at_least_64_characters_long_1234567890'
set :host_authorization, { exclude: [/.*/] }

get '/' do
  # 初始化遊戲狀態（如果尚未存在）
  unless session[:players]
    session[:players] = [
      Player.new("Player 1", "🔴"),
      Player.new("Player 2", "🟡")
    ]
    session[:current_player_idx] = 0
    session[:board] = Board.new
  end

  @board = session[:board]
  @players = session[:players]
  @current_player = @players[session[:current_player_idx]]
  
  erb :index
end

post '/drop' do
  content_type :json
  col_idx = params[:col].to_i
  board = session[:board]
  players = session[:players]
  current_player = players[session[:current_player_idx]]

  if board.drop_piece(col_idx, current_player.token)
    winner = board.winning_move?(col_idx, current_player.token) ? current_player.name : nil
    is_draw = board.full? && !winner
    
    unless winner || is_draw
      session[:current_player_idx] = (session[:current_player_idx] == 0 ? 1 : 0)
    end

    {
      status: 'success',
      grid: board.grid,
      current_player: players[session[:current_player_idx]].name,
      current_token: players[session[:current_player_idx]].token,
      winner: winner,
      is_draw: is_draw,
      game_over: !!(winner || is_draw)
    }.to_json
  else
    status 400
    { status: 'error', error: '該欄位已滿或無效。' }.to_json
  end
end

post '/reset' do
  session.clear
  { status: 'success' }.to_json
end

# 為了讓 Session 序列化自定義物件，我們需要確保 Board 與 Player 能被序列化
# 在簡單的 Sinatra 應用中，我們可以直接儲存資料結構，或是確保物件能 Marshalling。
# 由於 Board 裡面只是陣列，Player 只是屬性，通常沒問題。
