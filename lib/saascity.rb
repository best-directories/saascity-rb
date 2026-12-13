# frozen_string_literal: true

# Zero-dependency Ruby utilities for auditing SaaS landing page launch readiness
# (title, meta description, canonical link, Open Graph, JSON-LD, robots.txt AI rules).
#
# @see https://saascity.io SaaSCity Launch Directory
# @see https://saascity.io/best-saas-directories Best SaaS Directories Benchmark
# @see https://saascity.io/free-tools Free SEO & Launch Tools
# @see https://saascity.io/mcp SaaSCity Keyless MCP Server
module SaaSCity
  VERSION  = "0.1.0"
  BASE_URL = "https://saascity.io"
  MCP_URL  = "https://saascity.io/api/mcp"

  # Result of auditing an HTML document for core technical SEO launch tags.
  ReadinessAudit = Struct.new(
    :has_title,
    :has_meta_description,
    :has_canonical,
    :has_og_title,
    :has_og_image,
    :has_json_ld,
    :score,
    keyword_init: true
  )

  # Audits raw HTML markup for essential pre-launch SEO and social sharing tags.
  #
  # @param html [String] HTML source of a landing page
  # @return [ReadinessAudit]
  def self.audit_html(html)
    lower = html.to_s.downcase
    checks = {
      has_title: lower.include?("<title>") && lower.include?("</title>"),
      has_meta_description: lower.include?('name="description"') || lower.include?("name='description'"),
      has_canonical: lower.include?('rel="canonical"') || lower.include?("rel='canonical'"),
      has_og_title: lower.include?('property="og:title"') || lower.include?("property='og:title'"),
      has_og_image: lower.include?('property="og:image"') || lower.include?("property='og:image'"),
      has_json_ld: lower.include?("application/ld+json")
    }
    passed = checks.values.count(true)
    ReadinessAudit.new(**checks, score: (passed * 100) / checks.size)
  end

  # Checks whether a robots.txt file disallows a given crawler from `/`.
  #
  # @param robots_txt [String]
  # @param agent [String] Crawler user-agent (e.g. "GPTBot", "ClaudeBot", "Googlebot")
  # @return [Boolean]
  def self.crawler_disallowed?(robots_txt, agent)
    target = agent.to_s.downcase
    active = false
    robots_txt.to_s.each_line do |raw_line|
      line = raw_line.split("#", 2).first.to_s.strip
      next if line.empty?

      if line.downcase.start_with?("user-agent:")
        ua = line.split(":", 2)[1].to_s.strip.downcase
        active = (ua == target || ua == "*")
      elsif active && line.downcase.start_with?("disallow:")
        return true if line.split(":", 2)[1].to_s.strip == "/"
      end
    end
    false
  end
end
