Rails.application.routes.draw do
  root "books#index"
  get "up" => "rails/health#show", as: :rails_health_check

  # Authentication
  get "login",  to: "sessions#new"
  post "login", to: "sessions#create"
  post "logout", to: "sessions#destroy"

  # Registration
  get "register", to: "user#new"
  post "register", to: "user#create"

  # Books
  resources :books, except: :index
end
