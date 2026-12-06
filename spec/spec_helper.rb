# frozen_string_literal: true

# The specs build the theme with Jekyll (once per configuration) into a
# temporary directory and inspect the generated files with Nokogiri.
#
#   bundle exec rspec

require "jekyll"
require "json"
require "nokogiri"
require "tmpdir"

Dir[File.join(__dir__, "support", "**", "*.rb")].sort.each { |file| require file }

RSpec.configure do |config|
  config.include SiteHelpers

  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end
  config.mock_with(:rspec) { |mocks| mocks.verify_partial_doubles = true }

  config.disable_monkey_patching!
  config.order = :random
  Kernel.srand config.seed

  config.after(:suite) { SiteBuilder.cleanup }
end
