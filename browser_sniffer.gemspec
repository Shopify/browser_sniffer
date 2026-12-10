require File.expand_path("../lib/browser_sniffer/version", __FILE__)

Gem::Specification.new do |spec|
  spec.name = "browser_sniffer"
  spec.version = BrowserSniffer::VERSION
  spec.authors = ["Shopify"]
  spec.email = ["gems@shopify.com"]
  spec.description = "Parses user agent strings and boils it all down to a few simple classifications."
  spec.summary = "Parses user agent strings and boils it all down to a few simple classifications."
  spec.homepage = "https://github.com/Shopify/browser_sniffer"
  spec.licenses = %W[GPLv2 MIT]

  spec.files = `git ls-files`.split("\n")
  spec.test_files = `git ls-files -- {test,spec,features}/*`.split("\n")
  spec.executables = `git ls-files -- bin/*`.split("\n").map{ |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata['allowed_push_host'] = 'https://rubygems.org'

  spec.add_development_dependency "benchmark", ">= 0.4"
  spec.add_development_dependency "bundler"
  # 5.26.1 is the only release supporting both Ruby 3.0 (dropped in 5.26.2) and Ruby 4.0 / JRuby 10.1 (added in 5.26.1)
  spec.add_development_dependency "minitest", "= 5.26.1"
  spec.add_development_dependency "rake", ">= 13.4"
end
