# frozen_string_literal: true

# Credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/payconnect"

client = HiTechCloudPayconnect::Client.new
begin
  puts client.transactions.list_transactions.inspect
rescue HiTechCloudPayconnect::Error => e
  warn "#{e.class}: #{e.message}"
end
