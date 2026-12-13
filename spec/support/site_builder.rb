# frozen_string_literal: true

# Builds the site from the repository root into a temporary directory.
# Each distinct combination of config overrides and JEKYLL_ENV is built once
# and reused by every spec that asks for it.
#
# Builds run in UTC so post URLs don't depend on the machine's time zone: a
# post dated 2018-10-03 00:00 +0545 is 2018-10-02 in UTC, and its URL says so.
module SiteBuilder
  ROOT = File.expand_path("../..", __dir__)

  @builds = {}
  @tmpdirs = []

  class << self
    # Returns the build directory for a configuration, building it on first use.
    #
    # @param overrides [Hash{String => Object}] `_config.yml` keys to override
    # @param env [String] value of `JEKYLL_ENV` during the build
    # @return [String] path to the generated site
    # @example
    #   SiteBuilder.build({"disqus" => "demo"}, env: "development")
    def build(overrides = {}, env: "production")
      @builds[[overrides, env]] ||= run_build(overrides, env)
    end

    # Deletes every temporary build directory. Called once after the suite.
    #
    # @return [void]
    def cleanup
      @tmpdirs.each { |dir| FileUtils.remove_entry(dir) if File.directory?(dir) }
    end

    private

    # @param overrides [Hash{String => Object}]
    # @param env [String]
    # @return [String] the new temporary destination directory
    def run_build(overrides, env)
      destination = Dir.mktmpdir("prasad-site-")
      @tmpdirs << destination

      with_jekyll_env(env) do
        config = Jekyll.configuration(
          {"timezone" => "UTC"}.merge(overrides).merge(
            "source" => ROOT,
            "destination" => destination,
            "quiet" => true
          )
        )
        Jekyll::Site.new(config).process
      end

      destination
    end

    # Sets `JEKYLL_ENV` for the block and restores the previous value, so one
    # build's environment never leaks into another spec.
    #
    # @param env [String]
    # @yield the build to run under that environment
    # @return [Object] the block's result
    def with_jekyll_env(env)
      previous = ENV.fetch("JEKYLL_ENV", nil)
      ENV["JEKYLL_ENV"] = env
      yield
    ensure
      ENV["JEKYLL_ENV"] = previous
    end
  end
end
