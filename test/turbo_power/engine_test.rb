# frozen_string_literal: true

require "test_helper"

module TurboPower
  class EngineTest < ActiveSupport::TestCase
    test "pins turbo_power in the import map" do
      pin = Rails.application.importmap.packages["turbo_power"]

      assert_equal "turbo_power.esm.js", pin.path
      assert pin.preload
    end

    test "draws its import map before the one of the app" do
      paths = Rails.application.config.importmap.paths.map(&:to_s)

      assert_operator paths.index(TurboPower::Engine.root.join("lib/turbo_power/importmap.rb").to_s), :<, paths.index(Rails.root.join("config/importmap.rb").to_s)
    end

    test "precompiles the JavaScript" do
      assert_empty TurboPower::Engine::PRECOMPILE_ASSETS - Rails.application.config.assets.precompile
    end

    test "leaves apps without importmap-rails and an asset pipeline alone" do
      app = Struct.new(:config).new(Object.new)

      %w[turbo_power.assets turbo_power.importmap].each do |name|
        initializer = TurboPower::Engine.instance.initializers.find { |candidate| candidate.name == name }

        assert_nothing_raised { initializer.run(app) }
      end
    end
  end
end
