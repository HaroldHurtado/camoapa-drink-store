# Forzar configuración del logger para evitar nil
Rails.logger ||= ActiveSupport::Logger.new(STDOUT)
Rails.logger.level = :info
