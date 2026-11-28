#!/usr/bin/env ruby
# Run after building to verify public SOP routes and notebook exclusion.
require "pathname"

root = Pathname.new(__dir__).parent
destination = Pathname.new(ARGV.fetch(0, "_site")).expand_path(root)
private_sources = %w[_data/notebook.json _pages/notebook.md _includes/notebook-shelf.liquid _includes/personal-home.liquid]
private_sources.each { |path| raise "Private notebook source present: #{path}" if root.join(path).exist? }
raise "Notebook route was generated" if destination.join("notebook").exist?

Dir.glob(destination.join("**/*").to_s).each do |file|
  next unless File.file?(file)
  raise "Portal submission PDF included: #{file}" if file.match?(/portal-SOP.*\.pdf$/i)
  next unless file.match?(/\.(html|txt|json|xml)$/)
  text = File.read(file)
  if text.match?(%r{/notebook/|data-notebook|id=["'](?:outside|meaning|music|puzzles)-heading["']})
    raise "Notebook content or navigation leaked: #{file}"
  end
end

{
  "sop/index.html" => "/assets/pdf/Xiheng_Tom_Wang_SOP.pdf",
  "sop/mit/index.html" => "/assets/pdf/sop/mit/MIT-web-SOP-full.pdf",
  "sop/uiuc/index.html" => "/assets/pdf/sop/uiuc/UIUC-web-SOP-full.pdf"
}.each do |page, pdf|
  html = destination.join(page).read
  raise "Missing embedded SOP in #{page}" unless html.include?("data=\"#{pdf}#view=FitH")
  raise "Missing download in #{page}" unless html.include?("download=\"")
  raise "SOP file missing: #{pdf}" unless destination.join(pdf.delete_prefix("/")).binread.start_with?("%PDF-")
end

puts "Public site checks passed: SOP pages and PDFs present; notebook and portal PDFs excluded."
