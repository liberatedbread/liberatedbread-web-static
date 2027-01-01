#!/usr/bin/env ruby
# frozen_string_literal: true
#
# Validates app/banner.json, the ads the mobile app downloads at launch.
#
# The app never reports a bad config. It ignores the whole file if the main
# banner is malformed, skips a malformed targeted ad, and never shows an ad
# whose spec key matches no device spec. Each of those looks fine from here, so
# this makes them loud before the file ships.
#
# The rules mirror AdBannerConfig.tryParse in the mobile repo
# (lib/models/ad_banner.dart) and AdBannerService's size cap. Disabled ads are
# not checked, so switching ads off always passes.
#
#   ruby script/check-app-banner.rb [site_dir]
#
# Reads the built site, to check the bytes that ship and that our own links in
# them resolve. Exits non-zero if anything is wrong.

require "date"
require "json"
require "uri"
require "yaml"

SITE  = ARGV[0] || "_site"
PATH  = "#{SITE}/app/banner.json"
SPECS = "device-specs/devices/*.yaml"
HOST  = "liberatedbread.com"

VERSION     = 1
MAX_BYTES   = 64 * 1024
MAX_TARGETS = 32
MAX_CHARS   = { "id" => 64, "message" => 200, "cta" => 40 }.freeze

ROOT_KEYS   = %w[_readme version enabled banner targets].freeze
BANNER_KEYS = %w[id message cta url enabled].freeze
TARGET_KEYS = (BANNER_KEYS + %w[priority match]).freeze
MATCH_KEYS  = %w[spec_keys categories].freeze

# Spec keys renamed upstream, old => new. An installed app knows a device by
# the name in the specs it shipped with, so an ad lists both until the old
# releases are gone. The old key passes only beside the new one.
RENAMED = {
  "NIIMBOT D110 / B21 Thermal Label Printer|NIIMBOT (Wuhan Jingchen Intelligent Identification " \
  "Technology Co., Ltd., FCC ID 2ARXB)" =>
    "NIIMBOT D110 / B21 Thermal Label Printer|NIIMBOT (Wuhan Jingchen Intelligent Identification " \
    "Technology Co., Ltd., FCC grantee code 2ARXB)",
  "Rabbit Air MinusA2 (SPA-700A/SPA-780A) / A3 (SPA-1000N) / BioGS 2.0 (SPA-550A/SPA-625A)|Rabbit Air" =>
    "Rabbit Air MinusA2 (SPA-700A/SPA-780A/SPA-780N) / A3 (SPA-1000N) / " \
    "BioGS 2.0 (SPA-550A/SPA-625A)|Rabbit Air"
}.freeze

abort "error: #{PATH} does not exist — run `bundle exec jekyll build` first" unless File.file?(PATH)

begin
  config = JSON.parse(File.read(PATH, encoding: "UTF-8"))
rescue JSON::ParserError, EncodingError => e
  abort "error: #{PATH} is not valid JSON: #{e.message}"
end
abort "error: #{PATH} must hold a JSON object" unless config.is_a?(Hash)

@failures = []

def fail!(message)
  @failures << message
end

# A misspelt key is ignored by the app, so report it.
def check_keys(object, known, where)
  (object.keys - known).each { |key| fail! "#{where}: unknown key #{key.inspect}" }
end

# Only a real `false` switches an ad off; the app ignores a quoted one.
def enabled?(object, where)
  value = object.fetch("enabled", true)
  fail! "#{where}: enabled must be true or false, unquoted, got #{value.inspect}" unless [true, false].include?(value)
  value != false
end

def check_url(value, where)
  uri = begin
    URI.parse(value)
  rescue URI::Error
    nil
  end
  unless uri.is_a?(URI::HTTPS) && !uri.host.to_s.empty?
    return fail!("#{where}: url must be an https URL, got #{value.inspect}")
  end
  return unless uri.host == HOST

  page = File.join(SITE, uri.path)
  return if File.file?(page) || File.file?(File.join(page, "index.html"))

  fail! "#{where}: #{value} is not a page on this site"
end

def check_banner(banner, known, where)
  check_keys(banner, known, where)
  MAX_CHARS.each do |key, max|
    next if key == "cta" && !banner.key?(key) # the app defaults it to "Shop"

    value = banner[key]
    if !value.is_a?(String) || value.strip.empty?
      fail! "#{where}: #{key} must be non-empty text"
    elsif value.strip.length > max
      fail! "#{where}: #{key} is #{value.strip.length} characters, and the app cuts it at #{max}"
    end
  end
  check_url(banner["url"], where)
end

def check_match(match, catalogue, where)
  return fail!("#{where}: match must be an object") unless match.is_a?(Hash)

  check_keys(match, MATCH_KEYS, "#{where} match")
  MATCH_KEYS.each do |axis|
    values = match.fetch(axis, [])
    next fail!("#{where}: #{axis} must be a list") unless values.is_a?(Array)

    (values - catalogue[axis]).each do |value|
      next if axis == "spec_keys" && values.include?(RENAMED[value])

      fail! "#{where}: #{axis} entry #{value.inspect} matches no spec in device-specs/. " \
            "If the device was renamed upstream, list its new key too and add the pair to RENAMED."
    end
  end
  return unless MATCH_KEYS.all? { |axis| match.fetch(axis, []) == [] }

  fail! "#{where}: match names no spec_keys or categories, so the app skips this ad"
end

size = File.size(PATH)
fail! "file is #{size} bytes, and the app rejects anything over #{MAX_BYTES}" if size > MAX_BYTES
unless config["version"] == VERSION
  fail! "version must be #{VERSION}, got #{config['version'].inspect}: released apps show no ads for any other"
end
check_keys(config, ROOT_KEYS, "top level")

live = []
if enabled?(config, "top level")
  banner = config["banner"]
  if banner.is_a?(Hash)
    if enabled?(banner, "banner")
      check_banner(banner, BANNER_KEYS, "banner")
      live << banner["id"]
    end
  elsif !banner.nil?
    fail! "banner must be an object"
  end

  targets = config.fetch("targets", [])
  if targets.is_a?(Array)
    devices = Dir.glob(SPECS).map do |path|
      YAML.safe_load(File.read(path, encoding: "UTF-8"), permitted_classes: [Date, Time], aliases: true)["device"]
    end
    abort "error: no device specs found at #{SPECS}" if devices.empty?
    catalogue = {
      "spec_keys" => devices.map { |d| "#{d['name']}|#{d['manufacturer']}" },
      "categories" => devices.map { |d| d["category"] }.compact.uniq
    }

    enabled_targets = 0
    targets.each_with_index do |target, index|
      where = "targets[#{index}]"
      next fail!("#{where} must be an object") unless target.is_a?(Hash)

      where += " (#{target['id']})" if target["id"]
      next unless enabled?(target, where)

      enabled_targets += 1
      check_banner(target, TARGET_KEYS, where)
      check_match(target["match"], catalogue, where)
      priority = target.fetch("priority", 0)
      fail! "#{where}: priority must be a whole number, got #{priority.inspect}" unless priority.is_a?(Integer)
      live << target["id"]
    end
    if enabled_targets > MAX_TARGETS
      fail! "#{enabled_targets} targeted ads, and the app keeps only the first #{MAX_TARGETS}"
    end
  else
    fail! "targets must be a list"
  end

  # Dismissals are stored by id, so dismissing one would hide the other too.
  live.compact.tally.each { |id, count| fail! "id #{id.inspect} is used by #{count} ads" if count > 1 }
end

if @failures.empty?
  puts "OK — #{PATH}: #{live.empty? ? 'all ads are off' : "#{live.size} ads (#{live.join(', ')})"}"
  exit 0
end

warn "#{@failures.size} problem(s) in #{PATH}:"
@failures.each { |f| warn "  - #{f}" }
exit 1
