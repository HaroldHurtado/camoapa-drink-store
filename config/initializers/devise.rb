require "devise/orm/active_record"

Devise.setup do |config|
  config.sign_out_via = :delete
end
