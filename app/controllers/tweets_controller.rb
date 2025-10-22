class TweetsController < ApplicationController
  def index
    @tweets = Tweet.all
  end

  def new
    @tweet = Tweet.new
  end

  def create
    user = User.find_by(uid: session[:login_uid])
    if user.nil?
      redirect_to login_path, alert: "ログインしてください"
      return
    end
    
    @tweet = Tweet.new(message: params[:tweet][:message], user_id: user.id)
    if @tweet.save
      redirect_to tweets_path, notice: "登録完了"
    else
      render :new
    end
  end

  def destroy
    @tweet = Tweet.find(params[:id])
    @tweet.destroy
    redirect_to tweets_path, notice: "削除しました"
  end
end
