#!/usr/bin/env ruby
# Run after building to verify public SOP routes and notebook exclusion.
require "pathname"
require "json"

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

statements = JSON.parse(root.join("_data/sops.json").read)
urls = statements.map { |statement| statement.fetch("url") }
pdfs = statements.map { |statement| statement.fetch("pdf") }
raise "Duplicate SOP destinations" unless urls.uniq == urls && pdfs.uniq == pdfs
raise "Missing general SOP" unless urls.first == "/sop/"

statements.each do |statement|
  url, pdf = statement.values_at("url", "pdf")
  raise "Invalid SOP route: #{url}" unless url.match?(%r{\A/sop/(?:[a-z]+(?:-[a-z]+)*/)?\z})
  if url != "/sop/"
    school = url.split("/").last
    raise "Not a full school SOP: #{pdf}" unless pdf.match?(%r{\A/assets/pdf/sop/#{school}/[A-Za-z_-]+-web-SOP-full\.pdf\z})
  end
  page = "#{url.delete_prefix('/')}index.html"
  html = destination.join(page).read
  raise "Missing embedded SOP in #{page}" unless html.include?("data=\"#{pdf}#view=FitH")
  raise "Missing download in #{page}" unless html.include?("download=\"")
  raise "SOP file missing: #{pdf}" unless destination.join(pdf.delete_prefix("/")).binread.start_with?("%PDF-")
  urls.each do |target|
    raise "Missing school option in #{page}: #{target}" unless html.include?("value=\"#{target}\"")
    raise "Missing no-JavaScript school link in #{page}: #{target}" unless html.match?(%r{<noscript>.*?href="#{Regexp.escape(target)}".*?</noscript>}m)
  end
  raise "Incorrect selected school in #{page}" unless html.match?(%r{<option\s+value="#{Regexp.escape(url)}"\s+selected})
end

Dir.glob(destination.join("assets/pdf/sop/**/*.pdf").to_s).each do |file|
  path = "/#{Pathname.new(file).relative_path_from(destination)}"
  raise "Unlisted school PDF included: #{path}" unless pdfs.include?(path)
end

puts "Public site checks passed: #{statements.length} SOP pages, PDFs, and school selectors present; notebook and portal PDFs excluded."
