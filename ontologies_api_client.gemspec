Gem::Specification.new do |gem|
  gem.authors       = ["Paul R Alexander"]
  gem.email         = ["support@bioontology.org"]
  gem.description   = %q{Models and serializers for ontologies and related artifacts backed by 4store}
  gem.summary       = %q{This library can be used for interacting with a 4store instance that stores NCBO-based ontology information. Models in the library are based on Goo. Serializers support RDF serialization as Rack Middleware and automatic generation of hypermedia links.}
  gem.homepage      = "https://github.com/ncbo/ontologies_api_ruby_client"

  gem.files         = `git ls-files`.split($\)
  gem.executables   = gem.files.grep(%r{^bin/}).map{ |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.name          = "ontologies_api_client"
  gem.require_paths = ["lib"]
  gem.version       = "2.2.0"

  gem.add_dependency('activesupport', '>= 7.0', '< 9')
  gem.add_dependency('benchmark') # lib/ontologies_api_client/http.rb; leaves Ruby's default gems in 4.0
  gem.add_dependency('excon', '~> 1.5') # 1.5.0 redacts credentials on redirects
  gem.add_dependency('faraday', '~> 2.14', '>= 2.14.3') # 2.14.3 fixes SSRF and DoS advisories
  gem.add_dependency('faraday-excon', '~> 2.4')
  gem.add_dependency('faraday-multipart')
  gem.add_dependency('lz4_flex', '~> 1.1.2')
  gem.add_dependency('multi_json')
  gem.add_dependency('oj')
  gem.add_dependency('parallel')
  gem.add_dependency('request_store')
  gem.add_dependency('spawnling', '2.1.5')
end
