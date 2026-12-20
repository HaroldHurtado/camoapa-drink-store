require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module CamoapaDrinkStore
  class Application < Rails::Application
    config.time_zone = 'UTC'
    config.eager_load = false
    config.logger = ActiveSupport::Logger.new(STDOUT)

    # Idioma por defecto: español
    config.i18n.default_locale = :es
    config.i18n.available_locales = [:es, :en]
  end
end
