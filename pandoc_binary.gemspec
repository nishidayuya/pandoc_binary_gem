# frozen_string_literal: true

require_relative "lib/pandoc_binary/version"

Gem::Specification.new do |spec|
  spec.name = "pandoc_binary"
  spec.version = PandocBinary::VERSION
  spec.authors = ["Yuya.Nishida."]
  spec.email = ["yuya@j96.org"]

  spec.licenses = %w[GPL-2.0-or-later X11]
  spec.summary = "Provides binaries for Pandoc"
  spec.description = spec.summary
  spec.homepage = "https://github.com/nishidayuya/pandoc_binary_gem"
  spec.required_ruby_version = ">= 2.6.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  # The gzipped Pandoc executables are not in git: bin/update_pandoc_binary
  # fetches them before the gem is built.
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject do |f|
      (f == __FILE__) || f.match(%r{\A(?:(?:bin|test|spec|features)/|\.(?:git|travis|circleci)|appveyor)})
    end + Dir.glob("libexec/*.gz")
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html

  spec.add_development_dependency("debug")
end
