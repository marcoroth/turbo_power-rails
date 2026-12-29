# frozen_string_literal: true

require "rails/engine"

module TurboPower
  class Engine < Rails::Engine
    # If you don't want to precompile TurboPower's assets (eg. because you're using a JavaScript bundler),
    # you can do this in an initializer:
    #
    # config.after_initialize do
    #   config.assets.precompile -= TurboPower::Engine::PRECOMPILE_ASSETS
    # end
    #
    PRECOMPILE_ASSETS = %w[turbo_power.esm.js turbo_power.esm.js.map].freeze

    initializer "turbo_power.assets" do |app|
      app.config.assets.precompile += PRECOMPILE_ASSETS if app.config.respond_to?(:assets)
    end

    # The gem's pins are drawn before the app's `config/importmap.rb`, so a pin in the app wins.
    initializer "turbo_power.importmap", before: "importmap" do |app|
      next unless app.config.respond_to?(:importmap)

      app.config.importmap.paths << root.join("lib/turbo_power/importmap.rb")
      app.config.importmap.cache_sweepers << root.join("app/assets/javascripts")
    end

    # If the parent application does not use Active Job, app/jobs cannot
    # be eager loaded, because it references the ActiveJob constant.
    initializer "turbo_power.no_active_job", before: :set_eager_load_paths do
      Rails.autoloaders.main.do_not_eager_load("#{root}/app/jobs") unless defined?(ActiveJob)
    end

    initializer "turbo_power.stream_helpers", after: :initialize do
      Turbo::Streams::TagBuilder.include(TurboPower::StreamHelper)
    end

    initializer "turbo_power.broadcasts", after: :initialize do
      Turbo::Streams::Broadcasts.include(TurboPower::Broadcasts)
    end

    initializer "turbo_power.broadcastable", after: :initialize do
      Turbo::Broadcastable.include(TurboPower::Broadcastable)
    end
  end
end
