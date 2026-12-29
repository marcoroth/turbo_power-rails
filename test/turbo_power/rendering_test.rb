# frozen_string_literal: true

require "test_helper"

module TurboPower
  class RenderingTest < ActionCable::Channel::TestCase
    include Rails::Dom::Testing::Assertions
    include Turbo::Broadcastable::TestHelper

    ACTIONS = {
      inner_html: {},
      insert_adjacent_html: { position: "beforeend" },
      morph: {},
      outer_html: {}
    }.freeze

    setup do
      @message = Message.new(id: 1, content: "Hello & <b>welcome</b>")
    end

    ACTIONS.each do |action, attributes|
      test "#{action} with a block" do
        assert_dom_equal stream(action, "<p>Hello</p>", **attributes), render(%(<%= turbo_stream.#{action} "#element" do %><p>Hello</p><% end %>))
      end

      test "#{action} with a block escapes unsafe content" do
        assert_dom_equal stream(action, "Hello &amp; &lt;b&gt;welcome&lt;/b&gt;", **attributes), render(%(<%= turbo_stream.#{action} "#element" do %><%= message.content %><% end %>))
      end

      test "#{action} with a block and additional attributes" do
        assert_dom_equal stream(action, "<p>Hello</p>", something: "else", **attributes), render(%(<%= turbo_stream.#{action} "#element", something: "else" do %><p>Hello</p><% end %>))
      end

      test "#{action} with a partial" do
        assert_dom_equal stream(action, partial, **attributes), render(%(<%= turbo_stream.#{action} "#element", partial: "messages/message", locals: { message: message } %>))
      end

      test "#{action} with a record" do
        assert_dom_equal stream(action, partial, **attributes), render(%(<%= turbo_stream.#{action} "#element", message %>))
      end

      test "broadcast_#{action} with a partial" do
        @message.public_send("broadcast_#{action}", targets: "#element", partial: "messages/message", locals: { message: @message })

        assert_dom_equal stream(action, partial, **attributes), capture_turbo_stream_broadcasts(@message).first.to_html
      end
    end

    test "custom_action with a block" do
      assert_dom_equal %(<turbo-stream action="my_action" target="element"><template><p>Hello</p></template></turbo-stream>), render(%(<%= turbo_stream.custom_action :my_action, target: "element" do %><p>Hello</p><% end %>))
    end

    test "custom_action_all with a partial" do
      assert_dom_equal stream(:my_action, partial), render(%(<%= turbo_stream.custom_action_all :my_action, targets: "#element", partial: "messages/message", locals: { message: message } %>))
    end

    private

    def render(template)
      ApplicationController.render(inline: template, locals: { message: @message })
    end

    def partial
      "<p>Hello &amp; &lt;b&gt;welcome&lt;/b&gt;</p>"
    end

    def stream(action, content, **attributes)
      extra = attributes.map { |key, value| %( #{key}="#{value}") }.join

      %(<turbo-stream action="#{action}" targets="#element"#{extra}><template>#{content}</template></turbo-stream>)
    end
  end
end
