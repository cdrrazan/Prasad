# frozen_string_literal: true

RSpec.describe "Default layout" do
  # `let`, not constants: a constant defined inside a describe block lands on
  # Object and leaks into every other spec file.
  let(:bootstrap_css) { "https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" }
  let(:bootstrap_js) { "https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js" }
  let(:font_awesome) { "https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@7.3.1/css/all.min.css" }

  # Bootstrap 4 alpha / 4.x classes and attributes that Bootstrap 5 removed.
  let(:removed_bootstrap_classes) do
    %w[
      navbar-toggleable-md navbar-toggler-right card-block card-columns form-group
      btn-block pull-left pull-right ml-auto mr-auto pl-0 pr-0 text-right text-left
      float-left float-right
    ]
  end

  SiteHelpers::PAGES.each do |page|
    context "on #{page}" do
      subject(:doc) { html(page) }

      it "loads Bootstrap 5.3.9 CSS and JS from the CDN with SRI" do
        css = doc.at(%(link[href="#{bootstrap_css}"]))
        js = doc.at(%(script[src="#{bootstrap_js}"]))

        expect(css).not_to be_nil
        expect(js).not_to be_nil
        [css, js].each do |node|
          expect(node["integrity"]).to start_with("sha384-")
          expect(node["crossorigin"]).to eq("anonymous")
        end
      end

      it "loads Font Awesome 7.3.1 once and no other version" do
        icon_sheets = stylesheet_hrefs(doc).grep(/font-?awesome/i)
        expect(icon_sheets).to eq([font_awesome])
      end

      it "loads no jQuery, Tether, Masonry or IE10 workaround" do
        sources = script_srcs(doc).join("\n")
        expect(sources).not_to match(/jquery|tether|masonry|ie10/i)
      end

      it "uses no class removed in Bootstrap 5" do
        used = doc.css("[class]").flat_map { |node| node["class"].split }
        expect(used & removed_bootstrap_classes).to be_empty
      end

      it "uses Bootstrap 5 data attributes" do
        expect(doc.css("[data-toggle], [data-target]")).to be_empty
        expect(doc.at('.navbar-toggler[data-bs-toggle="collapse"][data-bs-target="#navbarsWow"]')).not_to be_nil
      end

      it "shows the site name as the navbar brand" do
        expect(doc.at(".navbar-brand").text.strip).to eq("John Doe")
      end

      it "loads Rubik through the Google Fonts CSS2 API" do
        fonts = stylesheet_hrefs(doc).grep(/fonts\.googleapis\.com/)
        expect(fonts.size).to eq(1)
        expect(fonts.first).to start_with("https://fonts.googleapis.com/css2?family=Rubik")
        expect(fonts.first).to include("display=swap")
      end

      it "only references local assets that exist" do
        local = (script_srcs(doc) + stylesheet_hrefs(doc)).select { |src| src.start_with?("/") && !src.start_with?("//") }
        local.each do |src|
          expect(File).to exist(site_file(src.delete_prefix("/"))), "#{page} references missing #{src}"
        end
      end
    end
  end

  it "keeps three.js and vanta.js off pages other than the home page" do
    (SiteHelpers::PAGES - ["index.html"]).each do |page|
      expect(script_srcs(html(page)).join("\n")).not_to match(/three|vanta/), "#{page} loads the hero scripts"
    end
  end
end
