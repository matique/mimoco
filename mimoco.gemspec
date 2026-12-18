require "mimoco/version"

#lib = File.expand_path("../lib", __FILE__)
#$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

Gem::Specification.new do |s|
  s.name = "mimoco"
  s.version = Mimoco::VERSION
  s.platform = Gem::Platform::RUBY
  s.summary = "Lightweight Minitest checks for Rails models and controllers"
  s.description = <<~EOS
    MiMoCo is a lightweight Minitest extension for checking
    Rails model validity, controller interfaces, and method behavior.
  EOS

  s.authors = ["Dittmar Krall"]
  s.email = ["dittmar.krall@matiq.com"]

  s.homepage = "https://github.com/matique/mimoco"
  s.license = "MIT"

  s.metadata["source_code_uri"] = "https://github.com/matique/mimoco"

  s.files = `git ls-files`.split("\n")
  s.require_paths = ["lib"]
  s.required_ruby_version = ">= 3"

  s.add_dependency "minitest"
  s.add_development_dependency "combustion"
end
