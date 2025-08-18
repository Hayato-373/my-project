class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tweet, only: [:create, :destroy]
  before_action :set_comment, only: [:destroy]

  def create
    tweet = Tweet.find(params[:tweet_id])
    comment = tweet.comments.build(comment_params) #buildを使い、contentとtweet_idの二つを同時に代入
    comment.user_id = current_user.id
    if comment.save
      flash[:success] = "コメントしました"
      redirect_back(fallback_location: root_path) #直前のページにリダイレクト
    else
      flash[:success] = "コメントできませんでした"
      redirect_back(fallback_location: root_path) #直前のページにリダイレクト
    end
  end

  def destroy
    # 投稿者本人だけ削除可能にする
    if @comment.user == current_user
      @comment.destroy
      flash[:success] = "コメントを削除しました"
    else
      flash[:alert] = "削除権限がありません"
    end
    redirect_back(fallback_location: root_path)
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:tweet_id])
  end

  def set_comment
    @comment = @tweet.comments.find(params[:id])
  end

  private

    def comment_params
      params.require(:comment).permit(:content)
    end
end
