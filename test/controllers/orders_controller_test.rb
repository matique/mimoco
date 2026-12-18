require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @order = Order.create!(name: "Name", qty: 123)
  end

  test "should get index" do
    get orders_url
    assert_response :success
  end

  test "should get new" do
    get new_order_url
    assert_response :success
  end

  test "should create order" do
    assert_difference("Order.count") do
      post orders_url, params: {order: {name: @order.name, qty: 234}}
    end

    assert_redirected_to order_url(Order.last)
  end

  test "should show order" do
    get order_url(@order)
    assert_response :success
  end

  test "should get edit" do
    get edit_order_url(@order)
    assert_response :success
  end

  test "should update order" do
    patch order_url(@order), params: {order: {name: @order.name}}
    assert_redirected_to order_url(@order)
  end

  test "should destroy order" do
    assert_difference("Order.count", -1) do
      delete order_url(@order)
    end

    assert_redirected_to orders_url
  end

  it "excludes ignored controller public methods" do
    klass = Class.new do
      def public_method = true
      def another_public_method = true
    end

    check_controllers(
      {klass => {public_methods: []}},
      ignore_methods: %i[public_method another_public_method]
    )
  end

  it "raises an error when valid parameters are missing" do
    assert_raises(Minitest::Checks::MissingValidError) do
      check_models({
        Order => {
          call_public_methods: %i[public_method],
          valids: []
        }
      })
    end
  end
end
