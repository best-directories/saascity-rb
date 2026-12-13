# saascity-rb

Zero-dependency Ruby helpers for auditing SaaS landing page launch readiness (`<title>`, meta description, canonical link, Open Graph, JSON-LD, and AI crawler `robots.txt` rules) — companion gem to [SaaSCity](https://saascity.io).

## Usage

```ruby
require "saascity"

audit = SaaSCity.audit_html(html)
puts "Launch readiness score: #{audit.score}/100"
puts "ClaudeBot blocked? #{SaaSCity.crawler_disallowed?(robots_txt, 'ClaudeBot')}"
```

## Links
- [SaaSCity](https://saascity.io)
- [Best SaaS Directories](https://saascity.io/best-saas-directories)
- [SaaSCity Free Tools](https://saascity.io/free-tools)
- [SaaSCity Keyless MCP Server](https://saascity.io/mcp)

## License
MIT
