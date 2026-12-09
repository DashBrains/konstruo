# Project rules

## Toolchain and compatibility

- Local development pins Ruby `3.3.5` in `.tool-versions`.
- `konstruo.gemspec` sets `required_ruby_version = '>= 3.2.0'`.
- CI in `.github/workflows/test.yml` tests Ruby `3.2`, `3.3`, `3.4`, `4.0`, and `truffleruby`. Keep changes compatible across those targets.

## Repository layout

- `lib/konstruo.rb`, `lib/konstruo/mapper.rb`, and `lib/konstruo/version.rb` hold the gem source.
- `lib/tapioca/dsl/compilers/konstruo_mapper.rb` holds the Tapioca DSL compiler for `Konstruo::Mapper` subclasses.
- `test/konstruo_test.rb` and `test/support/` hold Minitest tests and fixture mappers.
- `sorbet/` holds `sorbet/config`, `sorbet/tapioca/`, and generated RBIs under `sorbet/rbi/`.
- `tasks/` holds Rake tasks (`tasks/sorbet.rake` and `tasks/bundle_update.rake`).
- `bin/` holds `bin/setup`, `bin/console`, and `bin/tapioca`.

## Working commands and validation

- Install dependencies with `bin/setup` or `bundle install`.
- Run a targeted test with `bundle exec ruby -Ilib:test test/konstruo_test.rb -n <test_name>`.
- Run all Minitest tests with `bundle exec rake test`.
- Check style with `bundle exec rubocop` (configured by `.rubocop.yml`).
- Type check with `bundle exec srb tc` (configured by `sorbet/config`).
- Regenerate DSL RBIs with `bundle exec tapioca dsl` after changing `Konstruo::Mapper` or `lib/tapioca/dsl/compilers/konstruo_mapper.rb`. Check RBI drift locally with `bundle exec tapioca dsl --verify` and `bundle exec tapioca gems --verify` (`tapioca` 0.18.0 in `Gemfile.lock`; CI runs only `srb tc`).
- `bundle exec rake sorbet:update:all` (`tasks/sorbet.rake`) also runs three Spoom sigil-bump passes that can rewrite `# typed:` sigils in source files and ignores subprocess exit codes; inspect its output and diff if you run it.
- Audit dependencies with `bundle exec bundler-audit --update`.
- CI in `.github/workflows/lint_format.yml` is configured to run `bundle exec rubocop -f github`, `bundle exec bundler-audit --update`, and `bundle exec srb tc`. CI in `.github/workflows/test.yml` runs `bundle exec rake test` across the Ruby matrix.

## Release path

- Pushes to `main` run `.github/workflows/release.yml`.
- That workflow runs `lint_format.yml` and `test.yml`, then runs `release-please-action` (`release-type: ruby`). When a release is created, the workflow builds the gem with `gem build *.gemspec` and publishes it to RubyGems with `gem push *.gem`.
- Use `bin/console` for interactive checks against the gem.
