require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Code is not reloaded between requests.
  config.enable_reloading = false

  # Eager load code on boot for better performance.
  config.eager_load = true

  # Full error reports are disabled for production.
  config.consider_all_requests_local = false

  # Enable server timing.
  config.server_timing = false

  # Enable caching.
  config.action_controller.perform_caching = true
  config.cache_store = :memory_store
  config.public_file_server.headers = { "cache-control" => "public, max-age=#{1.year.to_i}" }

  # Store uploaded files on the local file system.
  config.active_storage.service = :local

  # Ensure mailer works correctly.
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: "csc517.adityapai.in" }

  # Log level and format for production.
  config.log_level = :info
  config.log_tags = [ :request_id ]

  # Use memory store cache.
  config.cache_store = :memory_store

  # Use a real queuing backend for Active Job.
  config.active_job.queue_adapter = :async

  # Enable locale fallbacks.
  config.i18n.fallbacks = true

  # Do not dump schema after migrations.
  config.active_record.dump_schema_after_migration = false

  # Allow your IP and subdomain.
  config.hosts << "152.7.178.100"
  config.hosts << "csc517.adityapai.in"

  # Serve static files.
  config.public_file_server.enabled = ENV['RAILS_SERVE_STATIC_FILES'].present?

  # Force SSL only for HTTPS subdomain.
  config.force_ssl = false

  # Highlight code that triggered database queries in logs.
  config.active_record.verbose_query_logs = false

  # Annotate rendered view with file names.
  config.action_view.annotate_rendered_view_with_filenames = false
end