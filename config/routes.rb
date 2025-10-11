Rails.application.routes.draw do
  root "home#index"

  get "/signup", to: "registrations#new"
  post "/signup", to: "registrations#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"

  get "/logout", to: "sessions#destroy"

  get "/about", to: "about#index"
  get "/mission", to: "about#mission"

  
  resources :profiles, only: [:show, :edit, :update]

  resources :reviews, only: [:index, :new, :create]


end
