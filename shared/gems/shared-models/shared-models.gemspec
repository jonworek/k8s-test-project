Gem::Specification.new do |spec|
  spec.name          = "shared-models"
  spec.version       = "0.1.0"
  spec.authors       = ["Your Name"]
  spec.email         = ["your.email@example.com"]

  spec.summary       = "Shared models and utilities for microservices"
  spec.description   = "Common models, validators, and utilities shared across microservices"
  spec.homepage      = "https://example.com"
  spec.license       = "MIT"

  spec.files         = Dir["lib/**/*", "README.md"]
  spec.require_paths = ["lib"]

  spec.add_dependency "activesupport", ">= 7.0"
  spec.add_dependency "jwt", "~> 2.7"
  spec.add_dependency "bunny", "~> 2.22"
end