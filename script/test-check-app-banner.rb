#!/usr/bin/env ruby
# frozen_string_literal: true
#
# Self-test for script/check-app-banner.rb. Writes small banner.json fixtures
# into throwaway site directories and runs the checker on each, the same way
# CI runs it on _site, so a rule that drifts from the app's parser fails here.
#
#   ruby script/test-check-app-banner.rb
#
# Run from the repository root (the checker reads device-specs/ from there).

require "date"
require "fileutils"
require "json"
require "open3"
require "tmpdir"
require "yaml"

CHECKER = File.expand_path("check-app-banner.rb", __dir__)

spec_path = Dir.glob("device-specs/devices/*.yaml").min
abort "error: no device specs found; run from the repository root" unless spec_path
device = YAML.safe_load(File.read(spec_path, encoding: "UTF-8"), permitted_classes: [Date, Time], aliases: true)["device"]
REAL_KEY = "#{device['name']}|#{device['manufacturer']}"

def base_config
  {
    "version" => 1,
    "banner" => { "id" => "test-banner", "message" => "Hello.", "cta" => "Shop",
                  "url" => "https://example.com/", "enabled" => true },
    "targets" => [
      { "id" => "test-target", "message" => "For one device.", "cta" => "Go",
        "url" => "https://example.com/t", "priority" => 1,
        "match" => { "spec_keys" => [REAL_KEY] }, "enabled" => true }
    ]
  }
end

# Runs the checker on [json] (a String, written verbatim) and returns
# [exit status, combined output].
def run_checker(json)
  Dir.mktmpdir("banner-test") do |site|
    FileUtils.mkdir_p(File.join(site, "app"))
    File.write(File.join(site, "app", "banner.json"), json, encoding: "UTF-8")
    out, status = Open3.capture2e("ruby", CHECKER, site)
    [status.exitstatus, out.force_encoding(Encoding::UTF_8)]
  end
end

@failures = 0

def expect(name, json, status:, output: nil)
  code, out = run_checker(json)
  ok = code == status && (output.nil? || out.include?(output))
  puts "#{ok ? 'ok  ' : 'FAIL'} #{name}"
  return if ok

  @failures += 1
  warn "     expected exit #{status}#{output ? " and output containing #{output.inspect}" : ''}, " \
       "got exit #{code}:\n#{out.gsub(/^/, '       ')}"
end

expect "a valid config passes", JSON.generate(base_config), status: 0

# The app's parser takes `version` only as a JSON integer; 1.0 decodes as a
# double in Dart and the whole file is ignored.
expect "version 1.0 is rejected",
       JSON.generate(base_config).sub('"version":1', '"version":1.0'),
       status: 1, output: "version must be 1"

# Dart's String.length counts UTF-16 code units, so an emoji counts twice.
emoji = base_config.tap { |c| c["banner"]["message"] = "\u{1F35E}" * 150 }
expect "length is counted in UTF-16 units", JSON.generate(emoji),
       status: 1, output: "message is 300 characters"

fits = base_config.tap { |c| c["banner"]["message"] = "\u{1F35E}" * 100 }
expect "200 UTF-16 units fit", JSON.generate(fits), status: 0

renamed = base_config.tap { |c| c["targets"][0]["match"]["spec_keys"] = ["Old Name|Old Maker"] }
expect "an unknown spec key says to keep the old key", JSON.generate(renamed),
       status: 1, output: "keep the old spec key next to the new one"

if @failures.zero?
  puts "All check-app-banner tests passed."
  exit 0
end
warn "#{@failures} check-app-banner test(s) failed."
exit 1
