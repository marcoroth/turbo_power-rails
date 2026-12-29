# frozen_string_literal: true

require "test_helper"

module TurboPower
  class HelpersTest < ActionDispatch::IntegrationTest
    test "Turbo tag builder includes TurboPower stream helpers" do
      assert_includes Turbo::Streams::TagBuilder, TurboPower::StreamHelper
    end

    test "Turbo tag builder only renders a template when there is content" do
      turbo_stream = Turbo::Streams::TagBuilder.new(ActionController::Base.new.view_context)

      assert_dom_equal %(<turbo-stream action="reset_form" targets="#form"></turbo-stream>), turbo_stream.reset_form("#form")
      assert_dom_equal %(<turbo-stream action="inner_html" targets="#element"><template><p>Hello</p></template></turbo-stream>), turbo_stream.inner_html("#element", "<p>Hello</p>")
    end
  end
end
