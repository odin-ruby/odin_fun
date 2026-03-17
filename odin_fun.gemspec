# frozen_string_literal: true

require_relative "lib/odin_fun/version"

Gem::Specification.new do |spec|
  spec.name = "odin_fun"
  spec.version = OdinFun::VERSION
  spec.authors = ["odinruby"]
  spec.email = ["odinruby@outlook.com"]

  spec.summary = "Ruby client for the odin.fun API (Bitcoin ecosystem tokens & trading)"
  spec.description = "A lightweight, idiomatic Ruby wrapper for the odin.fun public API.
    Provides easy access to token information, trades, search, and other endpoints."
  spec.homepage = "https://github.com/odin-ruby/odin_fun"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"
  #spec.metadata["allowed_push_host"] = "TODO: Set to your gem server 'https://example.com'"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/ .github/ .standard.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  spec.add_dependency "httparty", "~> 0.24.2"
  spec.post_install_message = "A simple and idiomatic Ruby wrapper for the odin.fun platform API—from the Bitcoin ecosystem."

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
