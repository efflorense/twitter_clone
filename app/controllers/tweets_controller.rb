class TweetsController < ApplicationController
  before_action :require_login
  before_action :set_tweet, only: [:show, :destroy]
  before_action :authorize_tweet, only: [:destroy]

  def index
    @tweet = Tweet.new
  
    followed_user_ids = current_user.following.pluck(:id)
  
    @tweets = Tweet.includes(:user)
                   .where(user_id: followed_user_ids + [current_user.id])
                   .order(created_at: :desc)
  end  
  
  def show
    # @tweet вже встановлений у set_tweet
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)
    if @tweet.save
      redirect_to tweets_path, notice: "Твіт створено!"
    else
      @tweets = Tweet.includes(:user).order(created_at: :desc)
      flash.now[:alert] = "Не вдалося створити твіт."
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: "Твіт видалено"
  end

  private

  def tweet_params
    params.require(:tweet).permit(:content, :image)
  end  

  def set_tweet
    @tweet = Tweet.find_by(id: params[:id])
    unless @tweet
      redirect_to tweets_path, alert: "Твіт не знайдено"
    end
  end  

  def authorize_tweet
    redirect_to tweets_path, alert: "Немає доступу" unless @tweet&.user_id == current_user.id
  end
end
