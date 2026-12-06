# frozen_string_literal: true

# Helpers for reading the generated site in specs.
module SiteHelpers
  # The HTML pages every build is expected to produce.
  PAGES = %w[
    index.html
    about.html
    contact.html
    theme-setup/index.html
    category/blog/index.html
    blog/2018/10/02/automating-the-newspaper-and-magazine-download.html
  ].freeze

  def site_dir(overrides = {}, env: "production")
    SiteBuilder.build(overrides, env: env)
  end

  def site_file(path, overrides = {}, env: "production")
    File.join(site_dir(overrides, env: env), path)
  end

  def read_site_file(path, overrides = {}, env: "production")
    File.read(site_file(path, overrides, env: env))
  end

  def html(path, overrides = {}, env: "production")
    Nokogiri::HTML5(read_site_file(path, overrides, env: env))
  end

  def xml(path, overrides = {}, env: "production")
    Nokogiri::XML(read_site_file(path, overrides, env: env))
  end

  def html_pages(overrides = {}, env: "production")
    dir = site_dir(overrides, env: env)
    Dir.glob("**/*.html", base: dir).sort
  end

  def script_srcs(doc)
    doc.css("script[src]").map { |node| node["src"] }
  end

  def stylesheet_hrefs(doc)
    doc.css('link[rel="stylesheet"]').map { |node| node["href"] }
  end
end
