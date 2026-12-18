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
    klass = Class.new do
      def self.class_method = true
    end

    check_controllers({
      klass => {
        class_methods: %i[class_method],
        call_class_methods: %i[class_method]
      }
    })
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

  it "rejects missing controller methods" do
    klass = Class.new do
      def existing_method = true
    end

    assert_raises(Minitest::Assertion) do
      check_controllers({
        klass => {respond_to: %i[missing_method]}
      })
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
end
