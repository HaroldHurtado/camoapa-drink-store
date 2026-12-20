Rails.application.routes.draw do
  devise_for :users

  # CRUD completo de categorías
  resources :categories

  # CRUD completo de productos
  resources :products

  # Página principal: lista de productos
  root "products#index"
end
