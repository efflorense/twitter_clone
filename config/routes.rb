Rails.application.routes.draw do
  root 'tweets#index'

  get    '/login',  to: 'sessions#new'
  post   '/login',  to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'
  get '/messages/new', to: redirect('/')

  resources :conversations, only: [:index, :show, :create]

  resources :tweets, only: [:index, :create, :destroy, :show] do
    resource :like, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]
  end

  resources :users, only: [:index, :show] do
    collection do
      get :search
    end
  end
  

  resources :users, only: [:new, :create, :show, :edit, :update, :index] do
    member do
      post 'follow', to: 'follows#create'
      delete 'unfollow', to: 'follows#destroy'
      get :followers
      get :following
    end
  end

  resources :follows, only: [:create, :destroy]

  resources :conversations, only: [:index, :show, :create, :new] do
    resources :messages, only: [:create]
  end


  resources :sessions, only: [:new, :create, :destroy]
end
