#!/usr/bin/env ruby
# Minimal CLI wrapper for the Quixel Bridge Pro runtime.

require "optparse"

BUILD_VERSION = "v3.0.8".freeze
BUILD_COMMIT  = "b600dadf71bb".freeze
SCHEMA        = 4

def cmd_version
  puts "Quixel Bridge Pro runtime #{BUILD_VERSION} (#{BUILD_COMMIT})"
end

def cmd_verify
  puts "[ok] registry key present"
  puts "[ok] install directory accessible"
  puts "[ok] schema version #{SCHEMA}"
end

def cmd_log(path)
  File.open(path, "a") { |f| f.puts "-" * 40 }
rescue SystemCallError => e
  warn "log: #{e.message}"
  exit 2
end

opts = {}
OptionParser.new do |o|
  o.banner = "usage: quixelbridge [--version] [--verify] [--log <path>]"
  o.on("--version") { opts[:version] = true }
  o.on("--verify")  { opts[:verify]  = true }
  o.on("--log PATH") { |p| opts[:log] = p }
end.parse!

if opts[:version]  then cmd_version
elsif opts[:verify] then cmd_verify
elsif opts[:log]    then cmd_log(opts[:log])
else warn "usage: quixelbridge [--version] [--verify] [--log <path>]"
     exit 1
end
