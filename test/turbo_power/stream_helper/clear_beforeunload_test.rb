# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class ClearBeforeunloadTest < StreamHelperTestCase
      test "clear_beforeunload" do
        stream = %(<turbo-stream action="clear_beforeunload"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.clear_beforeunload
      end

      test "clear_beforeunload with additional arguments" do
        stream = %(<turbo-stream something="else" action="clear_beforeunload"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.clear_beforeunload(something: "else")
      end
    end
  end
end
