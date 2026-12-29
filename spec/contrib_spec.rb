# frozen_string_literal: true

RSpec.describe Ract::Contrib do
  it 'has a version' do
    expect(described_class::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
  end

  it 'brings Ract with it' do
    expect(Ract.go { 6 * 7 }.value).to eq(42)
  end

  it 'loads no contrib until someone asks for it' do
    expect(Script.run('p Ract::Contrib.constants')).to eq("[:VERSION]\n")
  end
end
