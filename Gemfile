source "https://rubygems.org"

gem "jekyll", "~> 4.4.1"

group :jekyll_plugins do
  gem "jekyll-archives", "~> 2.3"
  gem "jekyll-feed", "~> 0.18"
  gem "jekyll-paginate-v2", "~> 3.0"
  gem "jekyll-seo-tag", "~> 2.9"
  gem "jekyll-sitemap", "~> 1.4"
end

# Specs build the site and check the generated HTML; Standard lints the Ruby
# in spec/. The group is optional so hosts that only build the site (Cloudflare
# Pages, Netlify...) neither install it nor need it at runtime. To use it:
#   bundle config set --local with test && bundle install
#   bundle exec rspec && bundle exec standardrb
group :test, optional: true do
  gem "nokogiri", "~> 1.19"
  gem "rspec", "~> 3.13"
  gem "standard", "~> 1.57"
end
