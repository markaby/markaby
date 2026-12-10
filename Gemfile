source "https://rubygems.org"

gem "builder"

group :test do
  gem "rake"
  gem "rspec"
  gem "test-unit"
  gem "ostruct" # Required by rake on Ruby 3.3+
end

group :lint do
  gem "standardrb" # Requires Ruby >= 2.6
  gem "racc" # Required by parser on Ruby 3.3+ (no longer a default gem)
  gem "base64" # Required by rubocop on Ruby 3.4+ (no longer a default gem)
end
