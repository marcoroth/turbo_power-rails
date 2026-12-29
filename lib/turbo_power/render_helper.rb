module TurboPower
  class RenderHelper
    extend ActionView::Helpers::TagHelper
    extend TurboPower::StreamHelper

    private

    def self.convert_to_turbo_stream_dom_id(target, include_selector: false)
      if Array(target).any? { |value| value.respond_to?(:to_key) }
        "#{"#" if include_selector}#{ActionView::RecordIdentifier.dom_id(*target)}"
      else
        target
      end
    end
  end
end
