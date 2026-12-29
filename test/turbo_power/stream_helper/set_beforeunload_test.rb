# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class SetBeforeunloadTest < StreamHelperTestCase
      test "set_beforeunload" do
        stream = %(<turbo-stream action="set_beforeunload"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.set_beforeunload
      end

      test "set_beforeunload with additional arguments" do
        stream = %(<turbo-stream something="else" action="set_beforeunload"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.set_beforeunload(something: "else")
      end
    end
  end
end
