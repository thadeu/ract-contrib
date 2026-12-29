# frozen_string_literal: true

require 'ract/contrib'
require 'timeout'

Dir[File.join(__dir__, 'support/**/*.rb')].each { |file| require file }

# Many examples make a task fail on purpose.
Thread.report_on_exception = false

RSpec.configure do |config|
  config.disable_monkey_patching!
  config.order = :random
  Kernel.srand config.seed

  config.around { |example| Timeout.timeout(20) { example.run } }
end
