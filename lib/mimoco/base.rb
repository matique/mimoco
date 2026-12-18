require "minitest"

module Minitest
  module Checks
    class MissingValidError < StandardError; end

    class Base
      attr_reader :minitest, :klass, :klass_hash, :where

      def self.run(data, minitest, ignore_methods = nil)
        new(minitest, ignore_methods).run(data)
      end

      def initialize(minitest, ignore_methods)
        @minitest = minitest
        @ignore = Array(ignore_methods).compact.map(&:to_sym)
      end

      def run(data)
        data.each do |klass, hash|
          @klass, @klass_hash = klass, hash
          hash.each do |function, value|
            @where = "#{klass}##{function}"

            unless respond_to?(function)
              raise ArgumentError, "Unknown check: #{@where}"
            end

            public_send(function, value)
          end
        end
      end

      def check_equal(expected, actual, msg = nil)
        @minitest.assert_equal normalize(expected),
          normalize(actual), message(msg)
      end

      def check_no_nil(actual, msg = nil)
        @minitest.refute_nil actual, message(msg)
      end

      def class_methods(expected)
        check_equal expected, defined_methods(:methods)
      end

      def call_class_methods(methods)
        methods.each do |meth|
          check_no_nil @klass.public_send(meth),
            "<#{meth}> should return no nil"
        end
      end

      private

      def normalize(methods)
        Array(methods).map(&:to_sym).sort
      end

      def message(msg = nil)
        [@where, msg].compact.join(": ")
      end

      def defined_methods(which)
        @klass.public_send(which, false).map(&:to_sym) - @ignore
      end
    end
  end
end
