# frozen_string_literal: true

# Runs a script in a new Ruby, for what needs its own process.
module Script
  LIB = File.expand_path('../../lib', __dir__)

  def self.run(code)
    IO.popen([RbConfig.ruby, '-W1', "-I#{LIB}", '-rract/contrib', '-e', code], err: [:child, :out], &:read)
  end
end
