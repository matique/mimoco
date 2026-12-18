require "test_helper"

class ModelsIgnoreTest < Minitest::Spec
  it "detects class methods when none are ignored" do
    models = {Order => {class_methods: %i[class_method]}}
    check_models models
  end

  it "excludes ignored class methods" do
    models = {Order => {class_methods: %i[]}}
    check_models models, ignore_methods: :class_method
  end

  it "detects public methods when none are ignored" do
    models = {Order => {public_methods: %i[public_method]}}
    check_models models
  end

  it "excludes ignored public methods" do
    models = {Order => {public_methods: %i[]}}
    check_models models, ignore_methods: :public_method
  end

  it "detects controller class methods when none are ignored" do
    controllers = {OrdersController => {class_methods: %i[class_method]}}
    check_controllers controllers
  end

  it "excludes ignored controller class methods" do
    controllers = {OrdersController => {class_methods: %i[]}}
    check_controllers controllers, ignore_methods: :class_method
  end
end
