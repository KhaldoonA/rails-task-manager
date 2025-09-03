Rails.application.routes.draw do
  devise_for :users
  root "home#index"
  
  resources :projects do
    resources :tasks, except: [:index]
  end
  
  resources :tasks, only: [:index, :show]
end