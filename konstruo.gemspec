# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require_relative 'lib/konstruo/version'

Gem::Specification.new do |spec|
  spec.name = 'konstruo'
  spec.version = Konstruo::VERSION
  spec.authors = ['DashBrains']
  spec.email = ['contact@dashbrains.dev']

  spec.summary = 'A gem that seamlessly converts JSON or hashes into Ruby objects with customizable field validation, type safety, and nested object support.'
  spec.description = 'A gem that seamlessly converts JSON or hashes into Ruby objects with customizable field validation, type safety, and nested object support.'
  spec.homepage = 'https://github.com/DashBrains/konstruo'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.2.0'

  spec.metadata['allowed_push_host'] = 'https://rubygems.org'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/DashBrains/konstruo'
  spec.metadata['changelog_uri'] = 'https://github.com/DashBrains/konstruo/blob/main/CHANGELOG.md'

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .atlas/ .git .github appveyor Gemfile]) ||
        %w[AGENTS.md CLAUDE.md atlas.json atlas.lock.json].include?(f)
    end
  end
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency('actionpack')
  spec.add_dependency('activesupport')
  spec.add_dependency('sorbet-static-and-runtime', '>= 0.5.11087')

  spec.metadata['rubygems_mfa_required'] = 'true'
end
