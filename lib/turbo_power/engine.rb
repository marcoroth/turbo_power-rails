# frozen_string_literal: true

require "rails/engine"

module TurboPower
  class Engine < Rails::Engine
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
