Rails.application.routes.draw do
  devise_for :users

  # CRUD completo de categorías
  resources :categories

  root "application#index"
end
