class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update]
  before_action :require_login, only: [:edit, :update]
  before_action :authorize_user, only: [:edit, :update]

  def new
    @user = User.new
  end

  def search
    if params[:query].present?
      @users = User.search_by_username(params[:query])
    else
      @users = User.none
    end
  end

  def create
    @user = User.new(user_params)
  
    if @user.save
      redirect_to login_path, notice: "Реєстрація успішна! Увійдіть, щоб продовжити."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def show
    @tweets = @user.tweets.order(created_at: :desc)
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "Профіль оновлено!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def followers
    @user = User.find(params[:id])
    @followers = @user.followers
  end
  
  def following
    @user = User.find(params[:id])
    @following = @user.following
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user
    redirect_to root_path, alert: "Немає доступу" unless @user == current_user
  end

  def user_params
    params.require(:user).permit(:username, :email, :avatar, :password, :password_confirmation)
  end
  
end
