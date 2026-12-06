# frozen_string_literal: true

RSpec.describe "Third-party integrations" do
  let(:post) { "blog/2018/10/03/automating-the-newspaper-and-magazine-download.html" }

  describe "Google Analytics 4" do
    let(:with_id) { {"google_analytics" => "G-TEST123"} }

    it "is left out when no measurement ID is set" do
      expect(read_site_file("index.html")).not_to match(/googletagmanager|google-analytics|gtag\(/)
    end

    it "loads gtag.js with the measurement ID in production" do
      doc = html("index.html", with_id)
      expect(doc.at('script[src="https://www.googletagmanager.com/gtag/js?id=G-TEST123"]')).not_to be_nil
      expect(doc.to_html).to include(%(gtag('config', "G-TEST123")))
    end

    it "is left out of development builds" do
      expect(read_site_file("index.html", with_id, env: "development")).not_to include("googletagmanager")
    end

    it "no longer ships the Universal Analytics snippet" do
      expect(read_site_file("index.html", with_id)).not_to include("analytics.js")
    end
  end

  describe "Disqus" do
    let(:with_disqus) { {"disqus" => "prasad-demo", "url" => "https://example.com"} }

    it "is left out when no shortname is set" do
      expect(read_site_file(post)).not_to include("disqus")
    end

    it "uses the universal embed over HTTPS with the page URL" do
      source = read_site_file(post, with_disqus)
      expect(source).to include(%(this.page.url = "https://example.com/#{post}"))
      expect(source).to include(%('https://' + "prasad-demo" + '.disqus.com/embed.js'))
      expect(source).not_to include("disqus_shortname")
    end
  end
end
