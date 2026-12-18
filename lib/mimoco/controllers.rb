require "mimoco/base"

module Minitest
  module Checks
    class Controllers < Base
      def respond_to(methods)
        instance = @klass.new

        methods.each do |method|
          msg = "#{@klass} should respond to #{method}"

          @minitest.assert instance.respond_to?(method), message(msg)
        end
      end

      def public_methods(expected)
        check_equal expected,
          defined_methods(:public_instance_methods)
      end
    end
  end
end
