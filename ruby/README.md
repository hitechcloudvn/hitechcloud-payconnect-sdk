# hitechcloud-payconnect (Ruby)

Official Ruby SDK for HiTechCloud Pay Connect. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-payconnect", git: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/payconnect"

client = HiTechCloudPayconnect::Client.new # reads HITECHCLOUD_PAYCONNECT_URL, HITECHCLOUD_PAYCONNECT_KEY, HITECHCLOUD_PAYCONNECT_SECRET
```

Errors inherit from `HiTechCloudPayconnect::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
