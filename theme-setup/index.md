---
layout: page
title: Ultimate Guide to setup Prasad Jekyll theme
comments: true
---

Prasad is the modified form of Affiliates Jekyll Theme.

- **Demo:** https://prasad.theme.rsynk.com

>You can view the full live site using this theme <a href="https://cdrrazan.com" target="_blank">
>HERE.</a> <br>

>If you need any help open the issue in <a href="https://github.com/cdrrazan/prasad/issues/new"
>target="_blank"> here.</a>


<h3> Features </h3>

- Built for Jekyll
> Built for Jekyll 4.4 and Ruby 4.0
- Works on GitLab Pages, Netlify and GitHub Pages
> GitHub Pages needs a GitHub Actions build: its default build doesn't support Jekyll 4 or jekyll-archives
- Featured Posts
- Index Pagination
- Post Categories
> categories/name
- Prev/Next Link
- Category Archives (this is not yet compatible with github pages though)
> compatible with netlify and gitlab pages
- Integrations:
    - Disqus Comments
    - Google Analytics
    - Sharethis Integration
    - Formspree.io Contact
- Design Features:
    - Bootstrap 5.3.9
    - Font Awesome 7
    - CSS grid post cards (no jQuery)
- Layouts:
    - Default
    - Sticky Sidebar
    - Page
    - Archive

#### How to Use

Let's move on to using Prasad template in Jekyll:

[Download](https://github.com/cdrrazan/prasad/archive/master.zip) or Fork *cdrrazan/prasad*.
- In your local project, open <code>_config.yml</code>. If your site is served from the domain root, leave <code>baseurl</code> empty (as in the demo config); if it lives in a subfolder, set it to that path, e.g. <code>baseurl: /blog</code>. Also, change your Google Analytics 4 measurement ID (G-...), Disqus username, Authors, ShareThis code (https://www.sharethis.com/) etc.

- Prasad's plugins (jekyll-paginate-v2, jekyll-archives, jekyll-seo-tag, jekyll-feed and jekyll-sitemap) are listed in the <code>Gemfile</code>. Install them with:
    - <code>$ bundle install</code>

- Locate the files and customize:
    - header & footer in <code>_layouts/default.html</code>.
    - homepage in <code>index.html</code>
    - contact form in <code>contact.html</code> (https://formspree.io/)
     > Suitable for any third party Contact form service provider.
    - post sidebar in <code>_includes/sidebar.html</code>
     > Suitable for Referral or Ads Code. You can make sidebar unsticky as well.
    - sign up form in <code>_includes/newsletter.html</code>
    > Suitable for any newsletter service: point the form at your provider's sign-up endpoint.
    - search box in <code>_includes/search.html</code>
    > Theme uses Simple-Jekyll-Search to search the posts listed in <code>search.json</code>.

- Start blogging by adding your .md files in <code>_posts</code>. You will see in examples in the download.
- YAML front matter
    - post featured - <code>featured:true</code>
    - post cover image - <code>cover: assets/images/mypic.jpg</code>
    > <code>image</code> is only used by jekyll-seo-tag for social previews
    - page comments - <code>comments:true</code>
    > Can setup multiple commenting system as well.
    - meta description (optional) - <code>description: "this is my meta description"</code>
    - permalinks (optional) - <code>permalink: /blog/this-is-link/</code>
    > Setting up custom permalink in the post section will override permalink config from _config.yml

YAML Post Example:
<pre class="highlight">
---
layout: post
title:  "We all wait for summer"
author: john
categories: [ Jekyll, tutorial ]
cover: assets/images/1.jpg
featured: true
permalink: /blog/permalinks-setup/
---
</pre>


YAML Page Example
<pre class="highlight">
---
layout: page
title: Prasad Template for Jekyll
comments: true
---
</pre>

- SEO
  - This theme uses jekyll-seo-tag plugins for SEO. Please refer to the [documentation of the plugins](https://github.com/jekyll/jekyll-seo-tag/blob/master/docs/usage.md) for additional theme uses and modification.

 - Instruction on deploying in Gitlab and Netlify
    - Gitlab: Add .gitlab-ci.yml for building Jekyll in Gitlab Pages
    - Netlify: Visit [this netlify docs](https://www.netlify.com/blog/2015/10/28/a-step-by-step-guide-jekyll-3.0-on-netlify/)

<h5> All the images posted here are for blog demo purpose only. </h5>
