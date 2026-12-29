# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class TurboHistoryPushTest < StreamHelperTestCase
      test "turbo_history_push" do
        stream = %(<turbo-stream url="/users/1" action="turbo_history_push"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_push("/users/1")
      end

      test "turbo_history_push with url as kwarg" do
        stream = %(<turbo-stream url="/users/1" action="turbo_history_push"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_push(url: "/users/1")
      end

      test "turbo_history_push with url as arg and kwarg" do
        stream = %(<turbo-stream url="/users/2" action="turbo_history_push"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_push("/users/1", url: "/users/2")
      end

      test "turbo_history_push with additional arguments" do
        stream = %(<turbo-stream url="/users/1" something="else" action="turbo_history_push"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_history_push("/users/1", something: "else")
      end
    end
  end
end
