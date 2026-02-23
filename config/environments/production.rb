Rails.application.configure do
  config.consider_all_requests_local = false
  config.eager_load = true
  config.public_file_server.enabled = ENV["RAILS_SERVE_STATIC_FILES"].present?
  config.assets.compile = false
  config.log_level = :info
  config.active_storage.service = :local
end
