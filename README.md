# MiMoCo

[![Gem Version](https://img.shields.io/gem/v/mimoco?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/mimoco)
[![Downloads](https://img.shields.io/gem/dt/mimoco?color=168AFE&logo=rubygems&logoColor=FE1616)](https://rubygems.org/gems/mimoco)
[![GitHub Build](https://img.shields.io/github/actions/workflow/status/matique/mimoco/rake.yml?logo=github)](https://github.com/matique/mimoco/actions/workflows/rake.yml)
[![Ruby Style Guide](https://img.shields.io/badge/code_style-standard-168AFE.svg)](https://github.com/standardrb/standard)
[![MIT License](https://img.shields.io/badge/license-MIT-168AFE.svg)](http://choosealicense.com/licenses/mit/)

*MiMoCo* (Minitest Models Controllers) helps you DRY up your tests
by specifying repetitive model and controller checks in a single table.


Mimoco doesn't replace the "assert"s of Minitest.
It provides quick, lightweight checks rather than replacing
your regular Minitest assertions.
Still, it has demonstrated to be useful, in particular,
to detect code changes which often went unseen.

## Installation

As usual:
```ruby
# Gemfile
gem "mimoco"
```
and run "bundle install".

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

Both `valids` and `invalids` accept arrays of hashes.

`call_public_methods` requires either a `valid` item
or at least one entry in `valids`.
*MiMoCo* uses these parameters to instantiate a model
before calling the specified methods.
Each method is expected to return a non-nil value.

## Usage for Controllers

```ruby
require "test_helper"
require "mimoco"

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

- `respond_to`: checks whether a newly instantiated controller
   responds to the specified methods.
- `class_methods`: checks the controller's class methods.
- `call_class_methods`: invokes class methods and
   checks that their return values aren't nil.
- `public_methods`: checks the controller's public instance methods.

Note that `respond_to` checks Ruby method availability,
not HTTP responses or controller action behavior.

## Ignoring Methods

Rails and other libraries may add public methods
to models and controllers (e.g. column_headers).

*MiMoCo* ignores `column_headers` by default when checking models.
Additional methods can be ignored using ignore_methods:

~~~ruby
check_models models, ignore_methods: :column_headers

check_controllers controllers,
  ignore_methods: %i[magic_method another_method]
~~~

Ignored methods are excluded from both class
and public instance method checks.

**What should exist, what should work,
and what should be valid &emdash; all in one table.**

## License

Copyright (c) 2022-2026 Dittmar Krall (www.matiq.com),
released under the [MIT license](https://opensource.org/licenses/MIT).
