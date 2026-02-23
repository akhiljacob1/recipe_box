Rails.application.configure do
  config.consider_all_requests_local = true
  config.action_view.annotate_rendered_view_with_filenames = false
  config.action_controller.perform_caching = false
  config.cache_store = :memory_store
  config.active_storage.service = :local
  config.action_mailer.raise_delivery_errors = false
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.assets.quiet = true
end
