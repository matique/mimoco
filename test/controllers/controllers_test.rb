require "test_helper"

class ControllersTest < ActionDispatch::IntegrationTest
  it "checks controller methods" do
    check_controllers({
      OrdersController => {
        respond_to: %i[create destroy edit index new show update],
        class_methods: %i[class_method],
        call_class_methods: %i[class_method],
        public_methods: %i[create destroy edit index new show update]
      }
    })
  end

  it "excludes ignored controller public methods" do
    klass = Class.new do
      def public_method = true
    end

    check_controllers(
      {klass => {public_methods: []}},
      ignore_methods: :public_method
    )
  end

  it "calls controller class methods" do
    controllers = {
      OrdersController => {
        call_class_methods: %i[class_method]
      }
    }

    check_controllers controllers
  end

  it "detects missing controller methods" do
    controllers = {
      OrdersController => {
        respond_to: %i[unknown_method]
      }
    }

    assert_raises(Minitest::Assertion) do
      check_controllers controllers
    end
  end

  it "raises an error for unknown checks" do
    error = assert_raises(ArgumentError) do
      check_controllers({
        OrdersController => {unknown_check: []}
      })
    end

    assert_match "Unknown check:", error.message
  end

  it "rejects controller class methods returning nil" do
    klass = Class.new do
      def self.class_method = nil
    end

    assert_raises(Minitest::Assertion) do
      check_controllers({
        klass => {call_class_methods: %i[class_method]}
      })
    end
  end
end
