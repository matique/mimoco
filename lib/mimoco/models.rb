require "mimoco/base"

module Minitest
  module Checks
    class Models < Base
      def valid(params)
        valids([params])
      end

      def valids(arr)
        arr.each { |params| one_valid(params) }
      end

      def invalid(params)
        invalids([params])
      end

      def invalids(arr)
        arr.each { |params| one_invalid(params) }
      end

      def public_methods(expected)
        check_equal expected,
          defined_methods(:public_instance_methods)
      end

      def call_public_methods(methods)
        params = valid_params
        row = @klass.new(params)

        methods.each do |meth|
          check_no_nil row.public_send(meth),
            "<#{meth}> should return no nil"
        end
      end

      private

      def valid_params
        params =
          if @klass_hash.key?(:valid)
            @klass_hash[:valid]
          else
            @klass_hash[:valids]&.first
          end

        if params.nil?
          raise(MissingValidError,
            "#{@klass}: valid parameters are required for call_public_methods")
        end

        params
      end

      def one_valid(params)
        row = @klass.new(params)

        @minitest.assert row.valid?,
          message("#{params} #{row.errors.full_messages}")
      end

      def one_invalid(params)
        row = @klass.new(params)

        @minitest.refute row.valid?,
          message("#{params} expected to be invalid")
      end
    end
  end
end
