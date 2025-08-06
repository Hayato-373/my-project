class TopController < ApplicationController
  def index
    @tweets = Tweet.all.order(created_at: :desc)
  end
end
