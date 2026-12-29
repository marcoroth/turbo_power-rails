# frozen_string_literal: true

require "test_helper"

module TurboPower
  module StreamHelper
    class InputSelectTest < StreamHelperTestCase
      test "input_select" do
        stream = %(<turbo-stream targets="#input" action="input_select"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.input_select("#input")
      end

      test "input_select with targets as kwarg" do
        stream = %(<turbo-stream targets="#input" action="input_select"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.input_select(targets: "#input")
      end

      test "input_select with target as kwarg" do
        stream = %(<turbo-stream target="input" action="input_select"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.input_select(target: "input")
      end

      test "input_select with targets as arg and kwarg" do
        stream = %(<turbo-stream targets="#better-input" action="input_select"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.input_select("#input", targets: "#better-input")
      end

      test "input_select with additional arguments" do
        stream = %(<turbo-stream targets="#input" something="else" action="input_select"><template></template></turbo-stream>)

        assert_dom_equal stream, turbo_stream.input_select("#input", something: "else")
      end
    end
  end
end
