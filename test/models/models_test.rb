require "test_helper"

class ModelsTest < Minitest::Spec
  it "detects and calls model methods" do
    check_models({Order => {
      valid: {name: "Name", qty: 123},
      invalid: {qty: :abc},
      class_methods: %i[class_method],
      call_class_methods: %i[class_method],
      public_methods: %i[public_method],
      call_public_methods: %i[public_method]
    }})
  end

  it "checks multiple models" do
    product = Class.new(ActiveRecord::Base) do
      self.table_name = "orders"
      def self.class_method = true
      def public_method = true
    end

    check_models({
      Order => {
        valid: {name: "Name", qty: 123},
        class_methods: %i[class_method],
        public_methods: %i[public_method]
      },
      product => {
        class_methods: %i[class_method],
        public_methods: %i[public_method]
      }
    })
  end

  it "excludes multiple ignored methods" do
    klass = Class.new do
      def self.class_method = true
      def self.another_class_method = true
    end

    check_models({klass => {class_methods: []}},
      ignore_methods: %i[class_method another_class_method])
    check_models({Order => {public_methods: []}},
      ignore_methods: %i[public_method another_public_method])
  end

  it "raises an error when valid parameters are missing" do
    assert_raises(Minitest::Checks::MissingValidError) do
      check_models({Order => {call_public_methods: %i[public_method]}})
    end
  end

  it "supports classes without a superclass" do
    klass = Class.new do
      def self.class_method = true
      def public_method = true
    end

    check_models({klass => {
      class_methods: %i[class_method],
      public_methods: %i[public_method]
    }})
  end

  it "raises an error for unknown checks" do
    error = assert_raises(ArgumentError) do
      check_models({Order => {unknown_check: []}})
    end

    assert_match "Unknown check:", error.message
  end

  it "does not allow calling private methods" do
    assert_raises(ArgumentError) do
      check_models({Order => {valid_params: []}})
    end
  end

  it "uses the first valid parameter set for method calls" do
    models = {
      Order => {
        valids: [
          {name: "Name", qty: 123},
          {qty: 123}
        ],
        call_public_methods: %i[public_method]
      }
    }

    check_models models
  end

  it "accepts methods returning false" do
    klass = Class.new(ActiveRecord::Base) do
      self.table_name = "orders"

      def self.class_method = false
      def public_method = false
    end

    check_models({
      klass => {
        valid: {name: "Name", qty: 123},
        call_class_methods: %i[class_method],
        call_public_methods: %i[public_method]
      }
    })
  end

  it "rejects methods returning nil" do
    klass = Class.new(ActiveRecord::Base) do
      self.table_name = "orders"

      def self.class_method = nil
      def public_method = nil
    end

    assert_raises(Minitest::Assertion) do
      check_models({
        klass => {
          call_class_methods: %i[class_method]
        }
      })
    end

    assert_raises(Minitest::Assertion) do
      check_models({
        klass => {
          valid: {name: "Name", qty: 123},
          call_public_methods: %i[public_method]
        }
      })
    end
  end
end
