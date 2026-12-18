require "minitest"

require "mimoco/version"
require "mimoco/base"
require "mimoco/models"
require "mimoco/controllers"

module Minitest
  module Checks
    IGNORE_MODEL = %i[column_headers]
    IGNORE_CONTROLLER = %i[]

    def check_models(data, ignore_methods: IGNORE_MODEL)
      Models.run(data, self, ignore_methods)
    end

    def check_controllers(data, ignore_methods: IGNORE_CONTROLLER)
      Controllers.run(data, self, ignore_methods)
    end
  end
end

Minitest::Test.include Minitest::Checks
