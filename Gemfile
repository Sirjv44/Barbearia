source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.9'

# Core Rails gems
gem 'rails', '~> 7.0.4'
gem 'pg', '~> 1.4'
gem 'puma', '~> 5.0'
gem 'sass-rails', '>= 6'
#gem 'webpacker', '~> 5.0'
gem 'turbo-rails'
gem 'stimulus-rails'
gem 'jbuilder', '~> 2.7'
gem 'bootsnap', '>= 1.4.4', require: false
gem 'image_processing', '~> 1.2'

# Authentication & Authorization
gem 'devise'
gem 'cancancan'

# UI & Frontend
gem 'bootstrap', '~> 5.2'
gem 'jquery-rails'

# Date & Time
gem 'chronic'

# Background Jobs
gem 'sidekiq'
gem 'redis', '~> 4.0'

# Configuration
gem 'dotenv-rails'

# Pagination
gem 'kaminari'

# Forms
gem 'simple_form'

# API
gem 'jsonapi-serializer'

group :development, :test do
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
  gem 'rspec-rails'
  gem 'tzinfo-data'
  gem 'rack-cors'
  gem 'factory_bot_rails'
  gem 'faker'
end

group :development do
  gem 'web-console', '>= 4.1.0'
  gem 'listen', '~> 3.3'
  gem 'webrick'
  gem 'annotate'
  gem 'bullet'
end