class ApplicationController < ActionController::Base
  # Exigir inicio de sesión para toda la app,
  # excepto en las pantallas propias de Devise (login, registro, etc.)
  before_action :authenticate_user!, unless: :devise_controller?

  private

  # Después de iniciar sesión, mostrar la lista de productos
  def after_sign_in_path_for(resource)
    products_path
  end
end
