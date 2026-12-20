Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.
  
  config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }
  config.action_mailer.perform_cabling = false
  
  # Configurar logger explícitamente para evitar nil
  config.logger ||= ActiveSupport::Logger.new(STDOUT)
  config.logger.level = :info
end