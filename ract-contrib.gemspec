# frozen_string_literal: true

require_relative 'lib/ract/contrib/version'

Gem::Specification.new do |spec|
  spec.name = 'ract-contrib'
  spec.version = Ract::Contrib::VERSION

  spec.authors = ['Thadeu Esteves Jr']
  spec.summary = 'Extras for Ract, made by its community'
  spec.description = 'Connects Ract to other libraries, and holds what is useful but too specific for the ract gem. ' \
                     'Each contrib loads only when you ask for it.'
  spec.homepage = 'https://github.com/thadeu/ract-contrib'
  spec.license = 'MIT'

  # The same as ract
  spec.required_ruby_version = '>= 4.1.0.rc1'

  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['bug_tracker_uri'] = "#{spec.homepage}/issues"
  spec.metadata['changelog_uri'] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['lib/**/*.rb', 'CHANGELOG.md', 'LICENSE', 'README.md', base: __dir__]
  spec.require_paths = ['lib']

  spec.add_dependency 'ract', '~> 1.0', '>= 1.0.1'
end
