# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class TurboHistoryReplaceTest < StreamHelperTestCase
      test "turbo_history_replace" do
        stream = %(<turbo-stream url="/users/1" action="turbo_history_replace"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_replace("/users/1")
      end

      test "turbo_history_replace with url as kwarg" do
        stream = %(<turbo-stream url="/users/1" action="turbo_history_replace"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_replace(url: "/users/1")
      end

      test "turbo_history_replace with url as arg and kwarg" do
        stream = %(<turbo-stream url="/users/2" action="turbo_history_replace"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_replace("/users/1", url: "/users/2")
      end

      test "turbo_history_replace with additional arguments" do
        stream = %(<turbo-stream url="/users/1" something="else" action="turbo_history_replace"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_replace("/users/1", something: "else")
      end
    end
  end
end
