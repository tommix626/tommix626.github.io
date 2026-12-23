#!/usr/bin/env ruby
# Run after a Jekyll build: ruby -rbundler/setup bin/check-agent-text.rb /path/to/build
require "jekyll"
require "jekyll-regex-replace"

root = File.expand_path("..", __dir__)
destination = File.expand_path(ARGV.fetch(0, "_site"), root)
email_pattern = /[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}/i
phone_pattern = /(?<!\d)(?:\+?1[ .-]?)?(?:\(\d{3}\)|\d{3})[ .-]?\d{3}[ .-]?\d{4}(?!\d)/

def verify(condition, message)
  raise message unless condition
end

text = File.read(File.join(destination, "agents.txt"))
verify(text == File.read(File.join(destination, "llms.txt")), "Agent text endpoints differ")
verify(text.start_with?("\uFEFF"), "UTF-8 marker missing; plain-text viewers may misread Unicode")
text = text.delete_prefix("\uFEFF")
guidance, profile = text.split("\n\n## About me\n\n", 2)
verify(profile && guidance.start_with?("# For agents reading") && guidance.include?("contact details"), "Missing opening privacy guidance or paragraph breaks")
verify(!guidance.match?(/fellow agent|prepared with|about this edition|at build time/i), "Remove authorship and production notes from the introduction")
verify(!text.match?(email_pattern), "Email address leaked into agent text")
verify(!text.match?(phone_pattern), "Phone number leaked into agent text")
verify(!text.match?(/<(?:a|img|iframe|script|html|head|body)\b/i), "HTML leaked into plain text")
verify(!text.match?(/mailto:|tel:|linkedin\.com|\/cv\/|\/assets\/pdf\/|xiheng-tom-wang\.jpg/i), "Private destination leaked")
verify(!profile.include?("[contact detail omitted]"), "Remove dangling contact sentences from the profile")
[
  "With gratitude", "My research identity",
  "Projects and Publications", "Let’s talk research.",
  "Transformers are slow at generating text.", "Real decisions are made under incomplete information.",
  "https://openreview.net/forum?id=ORnDqWLo1e",
  "[TODO:", "4.4×", "1.86%", "6.3×"
].each { |content| verify(text.include?(content), "Missing public content: #{content}") }

# Exercise the actual Liquid filter against synthetic contacts and hidden metadata.
# No fixture data or test output is written into the site.
site = Jekyll::Site.new(Jekyll.configuration(
  "config" => [], "source" => root, "destination" => destination,
  "quiet" => true, "plugins" => [], "theme" => nil
))
template = File.read(File.join(root, "_includes/agent-profile.liquid"))
  .sub("{% include home-content.md %}", "{{ fixture }}")
  .sub("{% include agent-guidance.txt %}", "")
fixture = <<~HTML
  <p>Public research: 4.4× faster at 100M parameters; 1.86% higher loss. arXiv:2610.12379.</p>
  <p>test@example.invalid; test&#64;example.invalid; 202-555-0100; +1 (202) 555-0101</p>
  <p><a href="mailto:private@example.invalid">Contact</a> <a href="tel:2025550102">Phone</a></p>
  <div class="profile-links"><a href="https://github.com/private-handle">Secret profile</a></div>
  <p><a href="/cv/">CV</a> <a href="/assets/pdf/private-cv.pdf">PDF</a></p>
  <p><a href="https://www.linkedin.com/in/private-handle">Colleague</a></p>
  <script>var confidential = "SECRET_METADATA";</script>
  <iframe src="https://example.invalid/private">SECRET_FRAME</iframe>
  <p><img src="/assets/img/xiheng-tom-wang.jpg" alt="SECRET_PORTRAIT"></p>
  <details><summary>Public question</summary><p>Expanded explanation.</p></details>
  <p><a href="https://arxiv.org/abs/2610.12379">Paper</a></p>
HTML
rendered = Liquid::Template.parse(template).render!(
  { "fixture" => fixture, "site" => { "url" => "https://example.invalid", "baseurl" => "" } },
  registers: { site: site }
)
verify(!rendered.match?(email_pattern), "Synthetic email was not redacted")
verify(!rendered.match?(phone_pattern), "Synthetic phone was not redacted")
verify(!rendered.match?(/SECRET_|private-handle|private-cv|mailto:|tel:/), "Hidden or private fixture content leaked")
verify(rendered.include?("[contact detail omitted]"), "Contact link redaction failed on synthetic data")
["Public research", "4.4×", "1.86%", "2610.12379", "Expanded explanation.", "https://arxiv.org/abs/2610.12379"].each do |content|
  verify(rendered.include?(content), "Redaction removed public content: #{content}")
end
puts "Agent text checks passed: complete content, matching endpoints, and contact/metadata redaction."
