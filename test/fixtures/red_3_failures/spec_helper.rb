# approvals needs json 2.x, so choose it before coverage loads Ruby's own json.
gem 'json', '~> 2.0'
require_relative 'coverage'
require 'approvals'
require 'approvals/rspec'

Approvals.configure do |config|
  config.approvals_path = './'
end

RSpec.configure do |config|
  config.add_setting :approvals_namer_class, {
    :default => Approvals::Namers::RSpecNamer
  }
  config.add_setting :approvals_path, {
    :default => './'
  }
end
