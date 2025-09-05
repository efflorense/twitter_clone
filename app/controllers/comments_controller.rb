class CommentsController < ApplicationController
  before_action :require_login
  before_action :set_tweet
  before_action :set_comment, only: [:destroy]
  before_action :authorize_comment, only: [:destroy]

  def create
    @comment = @tweet.comments.build(comment_params.merge(user: current_user))
    if @comment.save
      redirect_to tweets_path, notice: "Коментар додано"
    else
      redirect_to tweets_path, alert: "Не вдалося додати коментар"
    end
  end

  def destroy
    @comment.destroy
    redirect_to tweets_path, notice: "Коментар видалено"
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:tweet_id])
  end

  def set_comment
    @comment = @tweet.comments.find(params[:id])
  end

  def authorize_comment
    redirect_to tweets_path, alert: "Немає доступу" unless @comment.user == current_user
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end
