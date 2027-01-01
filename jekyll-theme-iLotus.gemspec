# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "jekyll-theme-ilotus"
  spec.version       = "0.2.0"
  spec.authors       = ["ik0r"]
  spec.email         = ["2631733+ik0r@users.noreply.github.com"]

  spec.summary       = "Yet another Jekyll theme"
  spec.homepage      = "https://github.com/ik0r/jekyll-theme-iLotus"
  spec.license       = "MIT"

  spec.metadata["plugin_type"] = "theme"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.required_ruby_version = ">= 2.7.0"

  spec.files = Dir[
    "_data/**/*",
    "_layouts/**/*",
    "_includes/**/*",
    "_sass/**/*",
    "assets/**/*",
    "_config.yml",
    "LICENSE",
    "README.md"
  ].reject { |f| File.directory?(f) || f.end_with?(".DS_Store") }

  spec.add_dependency "jekyll", ">= 4.3", "< 5.0"
  spec.add_dependency "jekyll-feed", "~> 0.17"
  spec.add_dependency "jekyll-seo-tag", "~> 2.8"
end
