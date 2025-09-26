require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module BarbershopPro
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments/, which are processed later.
    
    # Set time zone
    config.time_zone = 'America/Sao_Paulo'
    
    # Set default locale
    config.i18n.default_locale = :'pt-BR'
    config.i18n.available_locales = [:'pt-BR', :en]
    
    # Load locale files from subdirectories
    config.i18n.load_path += Dir[Rails.root.join('config', 'locales', '**', '*.{rb,yml}')]
    
    # Configuration to allow generation of helpers with namespaces
    config.generators do |g|
      g.test_framework :rspec
      g.factory_bot true
      g.helper true
      g.assets true
      g.view_specs false
      g.helper_specs false
      g.routing_specs false
      g.controller_specs false
      g.request_specs true
    end
    
    # CORS configuration for API
    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins '*'
        resource '/api/*',
          headers: :any,
          methods: [:get, :post, :put, :patch, :delete, :options, :head],
          expose: ['Content-Type', 'X-Total-Count']
      end
    end
    
    # Active Job configuration
    config.active_job.queue_adapter = :sidekiq
    
    # Action Mailer configuration
    config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }
    
    # Don't generate system test files.
    config.generators.system_tests = nil
  end
end