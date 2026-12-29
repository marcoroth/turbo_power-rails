# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class TurboVisitTest < StreamHelperTestCase
      test "turbo_visit default" do
        stream = %(<turbo-stream location="/users" turbo-action="advance" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit("/users")
      end

      test "turbo_visit with turbo_action as positional argument" do
        stream = %(<turbo-stream location="/users" turbo-action="replace" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit("/users", "replace")
      end

      test "turbo_visit with turbo_action as kwarg" do
        stream = %(<turbo-stream location="/users" turbo-action="replace" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit("/users", turbo_action: "replace")
      end

      test "turbo_visit with turbo_action and turbo_frame as positional arguments" do
        stream = %(<turbo-stream location="/users" turbo-action="replace" turbo-frame="modals" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit("/users", "replace", "modals")
      end

      test "turbo_visit all kwargs" do
        stream = %(<turbo-stream location="/users" turbo-action="replace" turbo-frame="modals" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit(location: "/users", turbo_action: "replace", turbo_frame: "modals")
      end

      test "turbo_visit with additional arguments" do
        stream = %(<turbo-stream location="/users" turbo-action="advance" something="else" action="turbo_visit"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.turbo_visit("/users", something: "else")
      end
    end
  end
end
