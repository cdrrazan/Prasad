# frozen_string_literal: true

# Helpers for reading the generated site in specs. Included into every
# example group by spec_helper.rb.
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

  # Path to the generated site for a configuration (built on first use).
  #
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [String]
  def site_dir(overrides = {}, env: "production")
    SiteBuilder.build(overrides, env: env)
  end

  # Absolute path of one generated file.
  #
  # @param path [String] path inside the site, e.g. "feed.xml"
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [String]
  def site_file(path, overrides = {}, env: "production")
    File.join(site_dir(overrides, env: env), path)
  end

  # Contents of one generated file.
  #
  # @param path [String] path inside the site
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [String]
  # @raise [Errno::ENOENT] if the build did not produce the file
  def read_site_file(path, overrides = {}, env: "production")
    File.read(site_file(path, overrides, env: env))
  end

  # Parses a generated page as HTML5.
  #
  # @param path [String] path inside the site
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [Nokogiri::HTML5::Document]
  # @example
  #   html("index.html").css("nav a")
  def html(path, overrides = {}, env: "production")
    Nokogiri::HTML5(read_site_file(path, overrides, env: env))
  end

  # Parses a generated XML file (feed, sitemap).
  #
  # @param path [String] path inside the site
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [Nokogiri::XML::Document]
  def xml(path, overrides = {}, env: "production")
    Nokogiri::XML(read_site_file(path, overrides, env: env))
  end

  # Every HTML file in the generated site, relative to its root.
  #
  # @param overrides [Hash{String => Object}] `_config.yml` keys to override
  # @param env [String] value of `JEKYLL_ENV` during the build
  # @return [Array<String>] sorted paths
  def html_pages(overrides = {}, env: "production")
    dir = site_dir(overrides, env: env)
    Dir.glob("**/*.html", base: dir).sort
  end

  # @param doc [Nokogiri::XML::Node]
  # @return [Array<String>] the `src` of every external script
  def script_srcs(doc)
    doc.css("script[src]").map { |node| node["src"] }
  end

  # @param doc [Nokogiri::XML::Node]
  # @return [Array<String>] the `href` of every stylesheet link
  def stylesheet_hrefs(doc)
    doc.css('link[rel="stylesheet"]').map { |node| node["href"] }
  end
end
