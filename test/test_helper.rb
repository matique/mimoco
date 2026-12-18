if ENV["COVERAGE"]
  require "simplecov"

  SimpleCov.start { skip "/test/" }
end

require "mimoco"
require "combustion"

Combustion.path = "test/internal"
Combustion.initialize! :active_record

require "rails/test_help"

require "ricecream"
