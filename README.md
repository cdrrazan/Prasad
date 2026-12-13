# Prasad: Jekyll Theme for Developer Portfolios and Blogs

[![Featured on Jekyll Themes](https://img.shields.io/badge/featured%20on-JT-red.svg)](https://jekyll-themes.com)
[![CI](https://github.com/cdrrazan/prasad/actions/workflows/ci.yml/badge.svg)](https://github.com/cdrrazan/prasad/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Jekyll 4.4](https://img.shields.io/badge/jekyll-4.4-red.svg)](https://jekyllrb.com)
[![Support on Ko-fi](https://img.shields.io/badge/Ko--fi-support-ff5e5b.svg?logo=ko-fi&logoColor=white)](https://ko-fi.com/digitonX)

> Prasad is a complete Jekyll theme designed for portfolio and blog for developers, developed from forked version of Affiliate Jekyll theme.

**Prasad** is a free, MIT-licensed **Jekyll theme** that combines a developer **portfolio**
home page (with an animated vanta.js hero) and a **blog**. It includes featured posts,
paginated post cards in a CSS grid, category archives, search, Disqus comments and SEO tags.

- **Live demo:** https://prasad.theme.rsynk.com
- **Theme setup guide:** https://prasad.theme.rsynk.com/theme-setup/

<img width="1506" alt="Screenshot 2025-01-19 at 7 17 22 AM" src="https://github.com/user-attachments/assets/0c451ae6-6821-4e3d-b09b-57912e1124eb" />

>You can view the full live site using this theme <a href="https://cdrrazan.com" target="_blank">
>HERE.</a> <br>

>If you need any help open the issue in <a href="https://github.com/cdrrazan/prasad/issues/new"
>target="_blank"> here.</a>

## Table of contents

- [Features](#features)
- [Tech stack](#tech-stack)
- [Getting started](#getting-started)
- [Installation methods](#installation-methods)
- [Configuration](#configuration)
- [Writing posts and pages](#writing-posts-and-pages)
- [Customization](#customization)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Deployment](#deployment)
- [Contributing](#contributing)
- [Support this project](#support-this-project)
- [Credits](#credits)
- [License](#license)
- [Author](#author)

## Features

| | Feature |
|---|---|
| 🧑‍💻 | Portfolio home page with an animated three.js / vanta.js hero |
| ⭐ | Featured posts row (`featured: true`) |
| 🧱 | Paginated post cards in a CSS grid (jekyll-paginate-v2) |
| 🗂️ | Category links and archive pages at `/category/NAME/` (jekyll-archives) |
| 🔗 | Related posts and previous/next links on every post |
| 👤 | Multiple authors with an author box |
| 🔎 | Client-side search (Simple-Jekyll-Search over `search.json`) |
| 💬 | Disqus comments on posts, and opt-in on pages |
| 📈 | SEO tags (jekyll-seo-tag), Atom feed (jekyll-feed), sitemap and robots.txt (jekyll-sitemap) |
| 📨 | Newsletter sign-up form and contact form, ready for any provider |
| 🎨 | Bootstrap 5, Font Awesome 7, Rouge syntax highlighting, no jQuery |
| 📊 | Google Analytics 4, only in production builds and only when configured |

## Tech stack

| Component | Version |
|---|---|
| Ruby | 3.4 (`.ruby-version`: 3.4.13; also runs on 4.0) |
| Jekyll | 4.4.1 |
| jekyll-archives / jekyll-paginate-v2 / jekyll-seo-tag / jekyll-feed / jekyll-sitemap | 2.3.0 / 3.0.0 / 2.9.1 / 0.18.0 / 1.4.0 |
| kramdown / Rouge / Dart Sass (sass-embedded) | 2.6.1 / 4.7.0 / 1.108.2 |
| Bootstrap, CSS and JS bundle (CDN) | 5.3.9 |
| Font Awesome Free (CDN) | 7.3.1 |
| Simple-Jekyll-Search / lunr.js (bundled) | 1.7.2 / 2.3.9 |
| three.js / vanta.js (CDN, home page only) | r134 / 0.5.24 |
| RSpec / Nokogiri / Standard (specs and lint) | 3.13 / 1.19 / 1.57 |

## Getting started

**Prerequisites:** Ruby 3.4 (or 4.0) and Bundler.

```bash
git clone https://github.com/cdrrazan/prasad.git my-site
```

```bash
cd my-site && bundle install
```

```bash
bundle exec jekyll serve
```

Open <http://localhost:4000>. To build the static site into `_site/`:

```bash
JEKYLL_ENV=production bundle exec jekyll build
```

Run the specs, which build the site and check the generated HTML, feed, sitemap and
pagination:

```bash
bundle config set --local with test   # once: the :test group is optional
bundle install
bundle exec rspec
bundle exec standardrb                # lint the Ruby specs
```

CI runs Standard, the specs and a production build on every push and pull request.

## Installation methods

<details open>
<summary><strong>1. Fork or clone (recommended)</strong></summary>

Fork [cdrrazan/prasad](https://github.com/cdrrazan/prasad) or clone it as shown in
[Getting started](#getting-started). Then:
- edit `_config.yml`
- replace the demo posts in `_posts/` and the demo pages (`index.html`, `about.html`, `contact.html`)
- change the hard-coded menu and footer in `_layouts/default.html`

</details>

<details>
<summary><strong>2. <code>remote_theme</code> (advanced, untested)</strong></summary>

Prasad isn't published as a gem, but [jekyll-remote-theme](https://github.com/benbalter/jekyll-remote-theme)
can pull its `_layouts`, `_includes`, `_sass` and `assets` from GitHub:

```yaml
# _config.yml
remote_theme: cdrrazan/prasad
plugins:
  - jekyll-remote-theme
  - jekyll-archives
  - jekyll-feed
  - jekyll-paginate-v2
  - jekyll-seo-tag
  - jekyll-sitemap
```

Limitations:
- Only layouts, includes, Sass and assets come from the theme. Copy `index.html`,
  `search.json`, `assets/css/custom.scss` and the `jekyll-archives` and `pagination`
  settings from this repo into your site.
- GitHub Pages' built-in build doesn't support Jekyll 4 or jekyll-archives, so build with
  GitHub Actions (see [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md)).

This method hasn't been tested with this theme. Please open an issue if you try it.

</details>

## Configuration

The main settings in `_config.yml`:

| Key | Purpose |
|---|---|
| `name`, `description` | Site name (title suffix, footer) and tagline |
| `url`, `baseurl` | Full site URL (recommended; not set in the demo) and subfolder path (leave empty at a domain root) |
| `pagination` | jekyll-paginate-v2 settings; `per_page` is the posts per home page (`6`) |
| `authors` | Author map used by `author:` in posts |
| `disqus` | Disqus shortname (comments load only when set) |
| `google_analytics` | GA4 measurement ID (`G-...`); loaded only when set, in production builds |
| `sharethis` | ShareThis `<script>` tag, inserted into `<head>` |
| `jekyll-archives` | Category archive pages using the `archive` layout |
| `twitter`, `facebook` | Social metadata for jekyll-seo-tag |
| `exclude` | Repository files that aren't published with the site |

**[docs/CONFIGURATION.md](docs/CONFIGURATION.md)** has the full reference: every key, its
default and whether it's required, plus a few demo settings that don't take effect.

## Writing posts and pages

```yaml
---
layout: post
title: "We all wait for summer"
author: john                     # key in _config.yml authors
categories: [ Jekyll, tutorial ]
cover: assets/images/1.jpg       # card and header image
featured: true                   # show in the Featured row
---
```

```yaml
---
layout: page
title: About
comments: true                   # Disqus under the page
---
```

## Customization

| What | Where |
|---|---|
| Navigation menu, newsletter band, social links, footer | `_layouts/default.html` |
| Home page (hero text and photo, vanta.js settings, sections) | `index.html` |
| Post page structure | `_layouts/post.html` |
| Post cards | `_includes/postbox.html`, `_includes/featuredbox.html` |
| Sidebar (search, newsletter, links) | `_includes/sidebar.html` |
| Newsletter form action | `_includes/newsletter.html` |
| Contact form action | `contact.html` |
| Your CSS overrides | `assets/css/user.css` (loaded after `theme.css`) |
| Sass rules and code colours | `assets/css/custom.scss`, `_sass/syntax.scss` |
| Your JavaScript | `assets/js/user.js` (empty; loaded on every page) |

Each layout and include starts with a comment listing what it renders and which variables
it reads.

## Architecture

```mermaid
graph TD
  default["default.html"]
  page["page.html"] --> default
  post["post.html"] --> default
  archive["archive.html"] --> default
  index["index.html"] --> default
  index --> featuredbox & postbox & pagination & sidebar
  archive --> postbox & sidebar
  post --> related_posts & disqus & sidebar
  sidebar --> search & newsletter
```

**[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)** has more diagrams and details.

## Project structure

```
.
├── _config.yml          # Site settings (demo values)
├── _layouts/            # default, page, post, archive
├── _includes/           # cards, sidebar, search, comments, pagination, share
├── _posts/              # Demo blog posts
├── _sass/syntax.scss    # Code highlighting colours
├── assets/
│   ├── css/             # theme.css (base), user.css (overrides), custom.scss
│   ├── js/              # theme.js, user.js, plus bundled search and lunr.js
│   ├── fonts/
│   └── images/
├── index.html           # Home page
├── about.html  contact.html  theme-setup/   # Demo pages
├── search.json          # Search index (feed.xml, sitemap.xml come from plugins)
├── spec/                # RSpec suite (bundle exec rspec)
├── docs/                # Architecture, configuration, deployment guides
└── .github/             # CI, Dependabot, issue and PR templates
```

## Deployment

Build with `bundle exec jekyll build` and publish `_site/` to any static host. The repo
includes a GitLab Pages pipeline (`.gitlab-ci.yml`). See
**[docs/DEPLOYMENT.md](docs/DEPLOYMENT.md)** for GitLab, GitHub Pages (via Actions) and
Netlify.

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for setup, commit
conventions and the PR process, and [CHANGELOG.md](CHANGELOG.md) for recent changes.
Please follow the [Code of Conduct](CODE_OF_CONDUCT.md), and report security issues
privately as described in [SECURITY.md](SECURITY.md).

## Support this project

Prasad is free and open source. If it saves you time, you can support its development:

[![Support on Ko-fi](https://img.shields.io/badge/Ko--fi-support-ff5e5b.svg?logo=ko-fi&logoColor=white)](https://ko-fi.com/digitonX)

## Credits

Prasad started as a fork of the [Affiliates Jekyll theme](https://www.wowthemes.net/free-jekyll-template-affiliates/)
by WowThemes.net. Bundled libraries (Simple-Jekyll-Search and lunr.js) and the
CDN-loaded ones (Bootstrap, Font Awesome, three.js, vanta.js) keep their own licenses.

## License

[MIT](LICENSE). Copyright (c) 2018 WowThemes.net, 2019–2025 Rajan Bhattarai.

## Author

**Rajan Bhattarai** ([@cdrrazan](https://github.com/cdrrazan))
