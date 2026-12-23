$:.unshift File.expand_path('../lib', __FILE__)
require 'cabbage_doc/version'

Gem::Specification.new do |s|
  s.name          = 'cabbage_doc'
  s.version       = CabbageDoc::VERSION
  s.summary       = 'Interactive API documentation generator.'
  s.description   = 'A lean and mean *interactive API* documentation generator.'
  s.authors       = ['Mihail Szabolcs']
  s.email         = 'szaby@kapost.com'
  s.files         = Dir.glob('{lib,web}/**/*.{rb,css,js,haml}')
  s.licenses      = 'MIT'
  s.homepage      = 'https://github.com/kapost/cabbage_doc'
  s.require_paths = ['lib']

  s.required_ruby_version = ">= 3.1"

  s.add_dependency 'redcarpet', '~> 3.6'
  s.add_dependency 'haml', '>= 6.0', '< 8'
  s.add_dependency 'sinatra', '>= 4.0', '< 5'
  s.add_dependency 'httparty', '>= 0.22'
  s.add_dependency 'json', '>= 2.7'
  s.add_dependency 'rake', '>= 10.0'
  s.add_dependency 'ostruct'
  s.add_dependency 'rouge', '>= 4.0'

  s.add_development_dependency 'rspec', '~> 3.4'
  s.add_development_dependency 'rspec-its'
  s.add_development_dependency 'rack-test'
  s.add_development_dependency 'rubygems-tasks'
end
