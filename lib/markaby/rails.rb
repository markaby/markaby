require "markaby"

module Markaby
  module Rails
    class TemplateHandler
      class << self
        def register!(options = {})
          self.options = options
          ActionView::Template.register_template_handler(:mab, new)
        end

        # TODO: Do we need this?
        # Default format used by Markaby
        # class_attribute :default_format
        # self.default_format = :html

        def options
          @options ||= {}
        end

        def options=(val)
          options.merge!(val)
          options
        end
      end

      def call(template, source = template.source)
        # Keep the template source on the first line of the generated code so
        # that line numbers in backtraces match the template (issue #20).
        "Markaby::Builder.new(Markaby::Rails::TemplateHandler.options, self) do; #{source}\nend.to_s\n"
      end
    end
  end
end
