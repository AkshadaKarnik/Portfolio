Rails.application.routes.draw do
  devise_for :users
  namespace :api do
    namespace :v1 do
      post "login", to: "auth#login"
      get "profile", to: "profile#show"
      resources :access_requests, only: [:create]
    end
  end
end
