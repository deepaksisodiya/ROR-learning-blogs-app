ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

# Load Rails test help
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    # Temporarily disabled while learning basic testing
    # fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end
