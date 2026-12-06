# frozen_string_literal: true

RSpec.describe "Home page" do
  subject(:doc) { html("index.html") }

  it "loads pinned three.js r134 and vanta.js 0.5.24 with SRI" do
    three = doc.at('script[src="https://cdn.jsdelivr.net/npm/three@0.134.0/build/three.min.js"]')
    vanta = doc.at('script[src="https://cdn.jsdelivr.net/npm/vanta@0.5.24/dist/vanta.net.min.js"]')

    [three, vanta].each do |node|
      expect(node).not_to be_nil
      expect(node["integrity"]).to start_with("sha384-")
    end
    expect(script_srcs(doc).join("\n")).not_to include("@latest")
  end

  it "loads the hero scripts before the VANTA.NET call" do
    scripts = doc.css("script")
    vanta_index = scripts.index { |node| node["src"].to_s.include?("vanta.net.min.js") }
    init_index = scripts.index { |node| node.text.include?("VANTA.NET(") }

    expect(vanta_index).to be < init_index
  end

  it "lays out post cards in the CSS grid" do
    grid = doc.at(".post-grid.listrecent")
    expect(grid).not_to be_nil
    expect(grid.css("> .grid-item .card")).not_to be_empty
    expect(doc.at(".masonrygrid")).to be_nil
  end

  it "shows featured posts in their own section" do
    expect(doc.css(".listfeaturedtag .card").size).to eq(2)
  end
end
