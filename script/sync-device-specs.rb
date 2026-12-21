#!/usr/bin/env ruby
# frozen_string_literal: true
#
# Generates _data/device_specs.json from device-specs/index.json, so
# device-specs.md can group the catalogue by category. Liquid cannot parse a
# JSON file outside _data/, and the index itself is ~850 KB, most of it links
# the page never shows.
#
#   ruby script/sync-device-specs.rb           # regenerate
#   ruby script/sync-device-specs.rb --check   # fail if the copy is stale (CI)
#
# Run it after every script/update-subtree and commit the result.

require "json"

SOURCE = "device-specs/index.json"
DEST   = "_data/device_specs.json"
PREFIX = "device-specs/devices/"

entries = JSON.parse(File.read(SOURCE, encoding: "UTF-8")).select { |e| e["path"].start_with?(PREFIX) }

# The index is upstream's; the files are what we actually serve.
indexed = entries.map { |e| e["path"] }.sort
present = Dir.glob("#{PREFIX}*.yaml").sort
unless indexed == present
  abort "error: #{SOURCE} and #{PREFIX} disagree: #{((indexed - present) + (present - indexed)).join(', ')}"
end

data = entries.map do |e|
  {
    "name"     => e["name"],
    "path"     => "/#{e['path']}",
    "category" => e["category"] || "other",
    "protocol" => e["protocol"],
    "vendor"   => e["manufacturer_status"],
    "verified" => e["testing_status"] == "verified"
  }
end
data.sort_by! { |e| [e["name"].downcase, e["path"]] }

output = "[\n#{data.map { |e| "  #{JSON.generate(e)}" }.join(",\n")}\n]\n"

if ARGV.include?("--check")
  current = File.exist?(DEST) ? File.read(DEST, encoding: "UTF-8") : nil
  abort "error: #{DEST} is stale. Run 'ruby script/sync-device-specs.rb' and commit it." unless current == output
  puts "ok: #{DEST} matches #{SOURCE} (#{data.size} specs)"
else
  File.write(DEST, output)
  puts "#{DEST}: #{data.size} specs"
end
