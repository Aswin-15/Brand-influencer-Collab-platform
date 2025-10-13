Rails.application.routes.draw do
  get "messages/create"
  get "chatrooms/index"
  get "chatrooms/show"
  get "chatrooms/create"
  root "home#index"

  get "/signup", to: "registrations#new"
  post "/signup", to: "registrations#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"

  get "/logout", to: "sessions#destroy"
  delete "/logout", to: "sessions#destroy"

  get "/about", to: "about#index"
  get "/mission", to: "about#mission"

  get "/wallet", to: "wallets#show"
  get '/settings', to: 'settings#index'

  resources :profiles, only: [:show, :edit, :update]

  resources :reviews, only: [:index, :new, :create]

  resources :chatrooms, only: [:index, :show, :create] do
    resources :messages, only: [:create]
  end

end
