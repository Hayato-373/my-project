Rails.application.routes.draw do
  devise_for :users
  get 'tweets/post' => 'tweets#post'
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end
  root 'top#index'
end