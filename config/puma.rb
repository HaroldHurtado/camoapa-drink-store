# Configuración de Puma (servidor web)
threads_count = ENV.fetch("RAILS_MAX_THREADS", 5).to_i
threads threads_count, threads_count

# Render provee el puerto en la variable PORT
port ENV.fetch("PORT", 3000)

# Entorno de ejecución (development / production)
environment ENV.fetch("RAILS_ENV", "development")

# Archivo del PID del servidor (crea el directorio si no existe)
pidfile_path = ENV.fetch("PIDFILE", "tmp/pids/server.pid")
require "fileutils"
FileUtils.mkdir_p(File.dirname(pidfile_path))
pidfile pidfile_path

# Permite reiniciar el servidor con un toque (tmp/restart.txt)
plugin :tmp_restart
