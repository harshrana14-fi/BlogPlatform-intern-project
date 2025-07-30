Rails.application.routes.draw do
  devise_for :users

  # Redirect users based on login status
  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  unauthenticated do
    root to: "home#index", as: :unauthenticated_root
  end

  namespace :api do
    resources :posts, only: [ :index, :show ]
  end

  # Custom routes
  get "dashboard", to: "dashboard#index", as: "dashboard"
  get "home/index"
  root "home#index"

  # Posts and nested comments routes
  resources :posts do
    resources :comments, only: [ :create ]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # ✅ Admin routes (hardcoded login)
  namespace :admin do
    get "login", to: "sessions#new"
    post "login", to: "sessions#create"
    delete "logout", to: "sessions#destroy"

    resources :posts, only: [ :index, :destroy ]
    resources :comments, only: [ :destroy ]
    resources :users, only: [ :index ]
  end
end
