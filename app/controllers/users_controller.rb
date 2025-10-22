class UsersController < ApplicationController
  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(uid: params[:user][:uid], password: params[:user][:password], age: params[:user][:age], password_confirmation: params[:user][:password_confirmation])
    if @user.save
      session[:login_uid] = @user.uid
      redirect_to tweets_path, notice: "登録完了"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    redirect_to users_path, notice: "削除しました"
  end
end
