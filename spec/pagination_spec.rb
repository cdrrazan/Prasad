# frozen_string_literal: true

RSpec.describe "Pagination (jekyll-paginate-v2)" do
  let(:one_per_page) do
    {
      "pagination" => {
        "enabled" => true,
        "per_page" => 1,
        "permalink" => "/page:num/",
        "indexpage" => "index",
        "sort_reverse" => true
      }
    }
  end

  it "fits all non-featured demo posts on one page with the default page size" do
    doc = html("index.html")
    expect(doc.at(".page-number").text).to include("Page 1 of 1")
    expect(File).not_to exist(site_file("page2/index.html"))
  end

  it "writes /pageN/ pages with newer and older links" do
    expect(File).to exist(site_file("page2/index.html", one_per_page))

    page2 = html("page2/index.html", one_per_page)
    expect(page2.at(".page-number").text).to include("Page 2 of 4")
    expect(page2.at("a.newer-posts")["href"]).to eq("/")
    expect(page2.at("a.older-posts")["href"]).to eq("/page3/")
    expect(page2.at("#jumptopageof")).not_to be_nil
  end

  it "links back from later pages without an index.html suffix" do
    page3 = html("page3/index.html", one_per_page)
    expect(page3.at("a.newer-posts")["href"]).to eq("/page2/")
  end

  it "lists the newest post first" do
    first = html("index.html", one_per_page).at(".listrecent .card-title a").text.strip
    expect(first).to eq("Automating the Newspaper download")
  end
end
