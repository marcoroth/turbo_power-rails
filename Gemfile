# frozen_string_literal: true

source "https://rubygems.org"

gemspec

gem "rake", "~> 13.0"
gem "rubocop", "~> 1.21"

group :test do
  gem "importmap-rails"
  gem "rails"
  # Ruby < 3.1 resolves Rails 7.1, whose JSON encoder passes `quirks_mode:`, which json 3 rejects.
  gem "json", "< 3" if RUBY_VERSION < "3.1"
  gem "simplecov"
  gem "sprockets-rails"
  gem "sqlite3"
end
