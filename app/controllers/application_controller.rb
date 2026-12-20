class ApplicationController < ActionController::Base
  # Exigir inicio de sesión para toda la app,
  # excepto en las pantallas propias de Devise (login, registro, etc.)
  before_action :authenticate_user!, unless: :devise_controller?

  def index
    @stats = {
      total_users: User.count,
      new_today: User.where("created_at >= ?", Time.zone.today.beginning_of_day).count,
      last_signup: User.maximum(:created_at)&.strftime("%d/%m/%Y %H:%M") || "—"
    }

    @users = User.order(created_at: :desc).limit(50).map do |user|
      {
        id: user.id,
        email: user.email,
        name: user.name,
        created_at: user.created_at.strftime("%d/%m/%Y %H:%M")
      }
    end
  end
end
