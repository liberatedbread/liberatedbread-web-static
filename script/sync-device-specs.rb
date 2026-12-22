#!/usr/bin/env ruby
# frozen_string_literal: true
#
# Generates _data/device_specs.json from the YAML in device-specs/devices/.
# /devices/ and /device-specs/ both list the catalogue from it, so a spec that
# exists upstream is on the site without anyone adding it to a page. Liquid
# cannot read YAML outside _data/, and the specs come to several MB.
#
#   ruby script/sync-device-specs.rb           # regenerate
#   ruby script/sync-device-specs.rb --check   # fail if the copy is stale (CI)
#
# script/update-subtree runs it. Run it by hand after adding a guide with a
# `protocol_spec` to _data/devices.yml, which is what marks a device "Guide".
#
# It reads the specs rather than device-specs/index.json because the index
# leaves out `device.integration`, and without that a device we can only
# recognise looks the same as one we can control.

require "date"
require "json"
require "yaml"

DEST   = "_data/device_specs.json"
INDEX  = "device-specs/index.json"
PREFIX = "device-specs/devices/"
GUIDES = "_data/devices.yml"
STAGES = "_data/support_stages.yml"

PROTOCOLS = {
  "ble" => "Bluetooth LE", "bluetooth_classic" => "Bluetooth Classic", "wifi" => "Wi-Fi", "lan" => "LAN",
  "zigbee" => "Zigbee", "zwave" => "Z-Wave", "obd2" => "OBD-II", "uart" => "UART", "can" => "CAN"
}.freeze

SECURITY = {
  "vulnerable" => "known security problem",
  "reported" => "reported security problem",
  "malicious" => "malicious device"
}.freeze

def load_yaml(path)
  YAML.safe_load(File.read(path, encoding: "UTF-8"), permitted_classes: [Date, Time], aliases: true)
end

# Every lookup below is a fetch, so a value upstream adds later stops the sync
# instead of being published under the wrong label.
def lookup(table, value, path, field)
  table.fetch(value) { abort "error: #{path}: unknown #{field} #{value.inspect}. Teach #{__FILE__} about it." }
end

# What this project has tried on a real device. The schema says a spec that
# does not mention testing is untested.
def testing(device, path)
  t = device["testing"] || {}
  case [t["status"] || "untested", t["detail"]]
  in ["verified", nil | "minimally-verified" | "mostly-verified"] then "hardware"
  in ["untested", "capture-verified"] then "captures"
  in ["untested", nil] then "untested"
  else abort "error: #{path}: unknown testing #{t.slice('status', 'detail')}. Teach #{__FILE__} about it."
  end
end

# One stage per device, described for readers in _data/support_stages.yml.
# identify_only outranks the testing result: having checked part of a protocol
# is no use to an owner if nothing here will control the device. The page still
# shows the testing result beside it.
def stage(device, tested, guide)
  return "reference" if device["category"] == "reference" # a published standard, not a device
  return "guide" if guide

  device["integration"] == "identify_only" ? "identify" : tested
end

paths = Dir.glob("#{PREFIX}*.yaml").sort

# The index is not read for the listing, but it is published as the machine
# entry point, so it has to describe the files we serve.
indexed = JSON.parse(File.read(INDEX, encoding: "UTF-8")).map { |e| e["path"] }.select { |p| p.start_with?(PREFIX) }.sort
unless indexed == paths
  abort "error: #{INDEX} and #{PREFIX} disagree: #{((indexed - paths) + (paths - indexed)).join(', ')}"
end

guides = load_yaml(GUIDES)["devices"].each_with_object({}) do |g, found|
  url = g["protocol_spec"] || g["opengreeniot_spec"] or next
  path = PREFIX + File.basename(url)
  abort "error: #{GUIDES}: #{g['slug']} points at #{path}, which does not exist" unless paths.include?(path)
  found[path] = "/devices/#{g['slug']}/"
end

data = paths.map do |path|
  device = load_yaml(path)["device"]
  tested = testing(device, path)
  advisory = device["security_advisory"]
  {
    "name"         => device["name"],
    "path"         => "/#{path}",
    "manufacturer" => device["manufacturer"],
    "category"     => device["category"].tr("_", " ").capitalize.sub(/\ATv\z/, "TV"),
    "protocol"     => lookup(PROTOCOLS, device["protocol"], path, "protocol"),
    "vendor"       => device["manufacturer_status"],
    "stage"        => stage(device, tested, guides[path]),
    "testing"      => tested,
    "guide"        => guides[path],
    "aliases"      => device["aliases"],
    "security"     => advisory && lookup(SECURITY, advisory["severity"], path, "security_advisory.severity"),
    "security_url" => advisory && advisory["advisory_url"].to_s[%r{\Ahttps?://\S+\z}]
  }.compact
end
data.sort_by! { |e| [e["name"].downcase, e["path"]] }

undescribed = data.map { |e| e["stage"] }.uniq - load_yaml(STAGES).map { |s| s["id"] } - ["reference"]
abort "error: #{STAGES} does not describe: #{undescribed.join(', ')}" unless undescribed.empty?

output = "[\n#{data.map { |e| "  #{JSON.generate(e)}" }.join(",\n")}\n]\n"

if ARGV.include?("--check")
  current = File.exist?(DEST) ? File.read(DEST, encoding: "UTF-8") : nil
  abort "error: #{DEST} is stale. Run 'ruby script/sync-device-specs.rb' and commit it." unless current == output
  puts "ok: #{DEST} matches #{PREFIX} (#{data.size} specs)"
else
  File.write(DEST, output)
  puts "#{DEST}: #{data.size} specs"
end
