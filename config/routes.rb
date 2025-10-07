Rails.application.routes.draw do
  root 'players#index'
  
  resources :players, except: [:edit, :update, :show]
  resources :matches, only: [:index, :new, :create]
  
  get 'leaderboard', to: 'matches#leaderboard'
end
