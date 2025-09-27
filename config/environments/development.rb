require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # ----------------------------------------------------------------------
  # DESATIVAR RESTART AUTOMÁTICO
  # ----------------------------------------------------------------------
  # Desativa reload automático de código, evitando restart contínuo no Windows
  config.cache_classes = true              # Não recarrega classes a cada request
  config.eager_load = false                 # Não carrega tudo na inicialização
  config.reload_classes_only_on_change = false
  config.enable_reloading = false           # Desativa reload automático
  config.file_watcher = ActiveSupport::FileUpdateChecker

  # ----------------------------------------------------------------------
  # LOGS E ERROS
  # ----------------------------------------------------------------------
  # Mostrar erros completos no browser
  config.consider_all_requests_local = true
  # Ativar server timing para medir performance
  config.server_timing = true
  # Log detalhado de queries
  config.active_record.verbose_query_logs = true
  # Adiciona tags de runtime nos logs do ActiveRecord
  config.active_record.query_log_tags_enabled = true
  # Log detalhado de jobs
  config.active_job.verbose_enqueue_logs = true
  # Print deprecations no log
  config.active_support.deprecation = :log
  # Raise error se houver migrations pendentes
  config.active_record.migration_error = :page_load
  # Annotate views com nomes de arquivo
  config.action_view.annotate_rendered_view_with_filenames = true

  # ----------------------------------------------------------------------
  # CACHE
  # ----------------------------------------------------------------------
  # Habilitar/desabilitar cache via tmp/caching-dev.txt
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = {
      "Cache-Control" => "public, max-age=#{2.days.to_i}"
    }
    config.cache_store = :memory_store
  else
    config.action_controller.perform_caching = false
    config.cache_store = :null_store
  end

  # ----------------------------------------------------------------------
  # ARQUIVOS UPLOAD
  # ----------------------------------------------------------------------
  config.active_storage.service = :local

  # ----------------------------------------------------------------------
  # MAILER
  # ----------------------------------------------------------------------
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }

  # ----------------------------------------------------------------------
  # OUTROS
  # ----------------------------------------------------------------------
  # Uncomment se quiser checar traduções faltantes
  # config.i18n.raise_on_missing_translations = true
end
