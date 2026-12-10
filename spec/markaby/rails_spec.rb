require File.expand_path(File.dirname(__FILE__) + "/../spec_helper")

# stub
module ActionView
  module Template
    class << self
      def register_template_handler(sym, handler)
        @template_handlers ||= {}
        @template_handlers[sym] = handler
      end

      def template_handlers
        @template_handlers ||= {}
      end
    end
  end
end

describe Markaby::Rails do
  it "should register the template handler" do
    Markaby::Rails::TemplateHandler.register!
    ActionView::Template.template_handlers[:mab].should be_a_kind_of(Markaby::Rails::TemplateHandler)
  end

  it "should be able to pass options" do
    Markaby::Rails::TemplateHandler.register!(indent: 2)
    Markaby::Rails::TemplateHandler.options[:indent].should == 2
  end

  describe Markaby::Rails::TemplateHandler, "#call" do
    before { Markaby::Rails::TemplateHandler.options.clear }
    after { Markaby::Rails::TemplateHandler.options.clear }

    def compile(source)
      Markaby::Rails::TemplateHandler.new.call(nil, source)
    end

    def render(source)
      instance_eval(compile(source), "template.mab", 1)
    end

    def error_line(source)
      render(source)
    rescue => e
      e.backtrace.grep(/template\.mab/).first[/template\.mab:(\d+)/, 1].to_i
    end

    it "should report the template's line numbers (issue #20)" do
      error_line("raise 'boom'").should eq(1)
      error_line("h1 'hi'\np 'x'\nraise 'boom'\n").should == 3
    end

    it "should render the template source" do
      render("h1 'hi'\np 'x'").should == "<h1>hi</h1><p>x</p>"
    end

    it "should handle comments on the first and last lines of the source" do
      render("# first\nh1 'hi'\n# last").should == "<h1>hi</h1>"
    end
  end
end
