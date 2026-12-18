require "test_helper"

class ModelsValidTest < Minitest::Spec
  it "accepts valid parameters" do
    models = {Order => {valid: {name: "Name", qty: 123}}}
    check_models models
  end

  it "accepts multiple valid parameter sets" do
    models = {
      Order => {
        valids: [
          {name: "Name", qty: 123},
          {qty: 123}
        ]
      }
    }
    check_models models
  end

  it "rejects invalid parameters" do
    models = {Order => {invalid: {qty: :abc}}}
    check_models models
  end

  it "rejects multiple invalid parameter sets" do
    models = {
      Order => {
        invalids: [
          {qty: :abc},
          {name: "Name", qty: :def}
        ]
      }
    }
    check_models models
  end
end
