require File.expand_path(File.dirname(__FILE__) + "/../spec_helper")

describe "Fragments" do
  it "should have method_missing as a private instance method" do
    private_methods = Markaby::Fragment.private_instance_methods.dup
    private_methods.map! { |m| m.to_sym }

    private_methods.should include(:method_missing)
  end

  it "supports keyword arguments when forwarding to string" do
    # Test that Fragment#method_missing properly forwards kwargs to the string
    mab = Markaby::Builder.new
    fragment = mab.capture { text "hello\xFFworld" }
    # encode method on String takes keyword arguments like invalid: :replace
    encoded = fragment.encode("UTF-8", invalid: :replace, replace: "?")
    expect(encoded).to eq("hello?world")
  end
end
