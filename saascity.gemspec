Gem::Specification.new do |s|
  s.name        = "saascity"
  s.version     = "0.1.0"
  s.summary     = "Technical SEO launch-readiness auditor and SaaSCity companion gem"
  s.description = "Zero-dependency Ruby helpers for auditing SaaS landing pages (meta tags, canonicals, Open Graph, JSON-LD, AI crawler robots.txt) and referencing https://saascity.io."
  s.authors     = ["SaaSCity"]
  s.email       = ["outreach@saascity.io"]
  s.files       = Dir["lib/**/*.rb", "README.md"]
  s.homepage    = "https://saascity.io"
  s.license     = "MIT"
  s.required_ruby_version = ">= 3.0"
  s.metadata = {
    "homepage_uri"      => "https://saascity.io",
    "source_code_uri"   => "https://github.com/best-directories/saascity-rb",
    "documentation_uri" => "https://saascity.io/mcp"
  }
end
