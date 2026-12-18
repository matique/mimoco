# MiMoCo

[![Gem Version](https://img.shields.io/gem/v/mimoco?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/mimoco)
[![Downloads](https://img.shields.io/gem/dt/mimoco?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/mimoco)
[![GitHub Build](https://img.shields.io/github/actions/workflow/status/matique/mimoco/rake.yml?logo=github)](https://github.com/matique/mimoco/actions/workflows/rake.yml)
[![Ruby Style Guide](https://img.shields.io/badge/code_style-standard-168AFE.svg)](https://github.com/standardrb/standard)
[![MIT License](https://img.shields.io/badge/license-MIT-168AFE.svg)](http://choosealicense.com/licenses/mit/)

*MiMoCo* (Minitest Models Controllers) helps you DRY up your tests
by specifying repetitive model and controller checks in a single table.


*MiMoCo* doesn't replace Minitest assertions.
It provides quick, lightweight checks rather than replacing
your regular assertions.

It is particularly useful for detecting code changes
that might otherwise go unnoticed.

## Installation

Add to your Gemfile:

~~~ruby
group :test do
  gem "mimoco"
end
~~~

## Usage for Models

```ruby
require "test_helper"

class ModelsTest < Minitest::Test
  def test_some
    models = {
      Order => {
        valid: {name: "Name", qty: 123},
        invalid: {qty: :abc},
        class_methods: %i[class_method],
        call_class_methods: %i[class_method],
        public_methods: %i[public_method],
        call_public_methods: %i[public_method]
      },
      Article => ...
    }

    check_models models
  end
end
```

The following checks are available:

- `valid`: Check one valid parameter set.
- `valids`: Check multiple valid parameter sets.
- `invalid`: Check one invalid parameter set.
- `invalids`: Check multiple invalid parameter sets.
- `class_methods`: Check the class methods.
- `call_class_methods`: Call specified class methods
   and check their return values.
- `public_methods`: Check public instance methods.
- `call_public_methods`: Call specified instance methods
   and check their return values.

Method checks consider methods defined directly on the specified class,
excluding inherited methods.

The `respond_to` check uses Ruby's normal method availability rules.

Both `valids` and `invalids` accept arrays of hashes.

`call_public_methods` requires valid parameters to instantiate a model.
You can provide either `valid` or `valids`.
When both are provided, `valid` takes precedence.

When using valids, the first parameter set is used.

Each called method must return a non-nil value.
Returning `false` is accepted.

## Usage for Controllers

```ruby
require "test_helper"

class ControllersTest < ActionDispatch::IntegrationTest
  def test_some
    controllers = {
      OrdersController => {
        respond_to: %i[create destroy edit index new show update],
        class_methods: %i[class_method],
        call_class_methods: %i[class_method],
        public_methods: %i[create destroy edit index new show update]
      }
      ArticlesController => ...
    }

    check_controllers controllers
  end
end
```

The following checks are available:

- `respond_to`: checks whether an instance responds to a method.
- `class_methods`: checks the controller's class methods.
- `call_class_methods`: checks methods defined directly on the controller class object.
- `public_methods`: checks methods defined directly on the controller class.

Note that `respond_to` checks Ruby method availability,
not HTTP responses or controller action behavior.

## Ignoring Methods

Rails and other libraries may add public methods
to models and controllers (e.g. column_headers).

*MiMoCo* ignores `column_headers` by default when checking models.
Controllers have no default ignored methods.

Additional methods can be ignored using ignore_methods:

~~~ruby
check_models models, ignore_methods: :column_headers

check_controllers controllers,
  ignore_methods: %i[magic_method another_method]
~~~

Ignored methods are excluded from both class
and public instance method comparisons.

**What should exist, what should work,
and what should be valid &emdash; all in one table.**

## License

Copyright (c) 2022-2026 Dittmar Krall (www.matiq.com),
released under the [MIT license](https://opensource.org/licenses/MIT).
