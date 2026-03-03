class CalculatorController < ApplicationController
  def index
    @histories = BettingPattern.order(created_at: :desc).limit(10)
  end

  def save
    # JSから送られてきたデータを保存
    BettingPattern.create(
      name: params[:name],
      count: params[:count],
      amount: params[:amount],
      pattern_data: params[:pattern_data] # 選んだ馬番のJSONデータ
    )
    redirect_to root_path, notice: '買い目を保存しました！'
  end
end
