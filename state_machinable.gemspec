# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'state_machinable/version'

Gem::Specification.new do |spec|
  spec.name          = "state_machinable"
  spec.version       = StateMachinable::VERSION
  spec.authors       = ["Santiago Herrera"]
  spec.email         = ["santiago@snapsheet.me"]

  spec.summary       = %q{Gem that adds functionality to statesman}
  spec.homepage      = "https://github.com/bodyshopbidsdotcom/state_machinable"
  spec.license       = "MIT"

  if spec.respond_to?(:metadata)
    spec.metadata['github_repo'] = 'https://github.com/bodyshopbidsdotcom/state_machinable'
    spec.metadata['allowed_push_host'] = 'https://rubygems.pkg.github.com/bodyshopbidsdotcom'
  else
    raise 'RubyGems 2.0 or newer is required to protect against ' \
      'public gem pushes.'
  end

  spec.files         = `git ls-files -z`.split("\x0").reject do |f|
    f.match(%r{^(test|spec|features)/})
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_development_dependency "bundler"
  spec.add_development_dependency "rake", "~> 10.0"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "pry"
  spec.add_development_dependency "activerecord", ">= 5.1", "< 8"
  spec.add_development_dependency "sqlite3", "~> 1.3"
  spec.add_dependency "statesman", "> 2.0", "< 10.0"
  spec.add_dependency "activesupport", ">= 4", "< 8"
end
