Rails.application.routes.draw do
  devise_for :users

  # CRUD completo de categorías
  resources :categories

  # CRUD completo de productos
  resources :products

  root "application#index"
end
