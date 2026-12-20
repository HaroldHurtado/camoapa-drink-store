Rails.application.configure do
  # Sin recarga de código en producción
  config.enable_reloading = false
  config.eager_load = false

  # Logs a STDOUT (Render captura la salida)
  config.logger = ActiveSupport::Logger.new(STDOUT)
  config.log_level = :info

  # Assets precompilados servidos desde public/assets
  config.assets.compile = false

  # URLs por defecto para correos
  config.action_mailer.default_url_options = {
    host: ENV.fetch("APP_HOST", "localhost"),
    protocol: "https"
  }

  # Almacenamiento local de archivos subidos (Active Storage)
  config.active_storage.service = :local
  # Sin procesamiento de variantes de imagen
  config.active_storage.variant_processor = :disabled

  # Clave secreta tomada de la variable de entorno SECRET_KEY_BASE
  config.secret_key_base = ENV["SECRET_KEY_BASE"] if ENV["SECRET_KEY_BASE"]
end
