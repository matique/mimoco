# Mimoco &mdash; Quick Guide

*Mimoco* is a lightweight Minitest extension
for checking Rails models and controllers.

**Test the essentials. Trust the rest.**

## Installation

Add to your Gemfile:

~~~ruby
group :test do
  gem "mimoco"
end
~~~

## Setup

In `test/test_helper.rb`:

~~~ruby
require "mimoco"
~~~

*Mimoco* automatically extends `Minitest::Test` with:

- check_models
- check_controllers

## Models

~~~ruby
check_models({
  Order => {
    valid: {name: "Order", qty: 123},
    invalid: {qty: :abc},

    class_methods: %i[class_method],
    call_class_methods: %i[class_method],

    public_methods: %i[public_method],
    call_public_methods: %i[public_method]
  }
})
~~~

### Available checks

| Check | Description |
| :---- | :---------- |
| `valid`               | Check one valid parameter set |
| `valids`              | Check multiple valid parameter sets |
| `invalid`             | Check one invalid parameter set |
| `invalids`            | Check multiple invalid parameter sets |
| `class_methods`       | Check expected class methods |
| `call_class_methods`  | Call class methods and check non-nil results |
| `public_methods`      | Check expected public instance methods |
| `call_public_methods` | Call instance methods and check non-nil results |

### Multiple models

~~~ruby
check_models({
  Order => {
    valid: {name: "Order", qty: 123}
  },
  Product => {
    valid: {name: "Product"}
  }
})
~~~

### Calling instance methods

`call_public_methods` requires valid parameters to instantiate the model.

You can provide either `valid` or `valids`:

~~~ruby
check_models({
  Order => {
    valid: {name: "Order"},
    call_public_methods: %i[public_method]
  }
})
~~~

When using `valids`, the first parameter set is used.

## Controllers

~~~ruby
check_controllers({
  OrdersController => {
    respond_to: %i[index show],
    class_methods: %i[class_method],
    call_class_methods: %i[class_method],
    public_methods: %i[create destroy edit index new show update]
  }
})
~~~

### Available checks

| Check | Description |
| :---- | :---------- |
| `respond_to`         | Check selected controller instance methods |
| `class_methods`      | Check expected class methods |
| `call_class_methods` | Call class methods and check non-nil results |
| `public_methods`     | Check expected public instance methods |

## Ignoring methods

Some methods may not need to be checked.

Use ignore_methods:

~~~ruby
check_models models, ignore_methods: :column_headers
~~~

Multiple methods are supported:

~~~ruby
check_models models, ignore_methods: %i[column_headers another_method]
~~~

The default ignored model method is `column_headers`.

Controllers have no default ignored methods.

## Assertions

Mimoco uses Minitest assertions internally.

- Expected method lists are compared.
- Valid parameters must produce valid models.
- Invalid parameters must produce invalid models.
- Called methods must not return nil.

Methods returning false are accepted.

## Errors

Mimoco raises:

- `ArgumentError` for unknown checks.
- `Minitest::Checks::MissingValidError` when call_public_methods
   has no valid parameters.

## Philosophy

Mimoco deliberately keeps testing simple.

Test model validity, public interfaces, and essential method behavior.

Leave the rest to Ruby, Rails, and Minitest.
