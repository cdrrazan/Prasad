# Configuration reference

Everything Prasad reads from `_config.yml` (`site.*`) and from page or post front matter
(`page.*` / `post.*`). Values in **Demo value** are what ships in this repository's
`_config.yml`; replace them with your own.

## Site settings (`_config.yml`)

| Key | Demo value | Used by | Required | What it does |
|---|---|---|---|---|
| `name` | `John Doe` | `default.html` | yes | Site name: page `<title>` suffix, logo alt text, footer copyright |
| `description` | `Just another website` | `default.html`, jekyll-seo-tag | recommended | Site tagline and default meta description |
| `logo` | `/assets/images/logo.png` | `default.html`, jekyll-seo-tag | no | See [note 1](#notes) |
| `pagination` | `per_page: 6`, `permalink: '/page:num/'`, `indexpage: 'index'` | jekyll-paginate-v2 | yes | Home page pagination. `per_page` is the page size; keep `indexpage: 'index'` so the pages are written as `index.html` (and listed in the sitemap) |
| `baseurl` | *(empty)* | every template | no | Path prefix when the site lives in a subfolder (e.g. `/blog`). Leave empty for a domain root; don't use `/` |
| `url` | *(not set)* | `absolute_url`, `share.html`, jekyll-seo-tag, jekyll-feed | recommended | Full site URL, e.g. `https://example.com`. Without it, "absolute" links stay relative and social/feed URLs are incomplete |
| `google_analytics` | *(empty)* | `analytics.html` | no | GA4 measurement ID (`G-...`). See [note 2](#notes) |
| `disqus` | *(empty)* | `disqus.html` | no | Disqus shortname; comments only load when set |
| `sharethis` | *(empty)* | `default.html` | no | Raw HTML (the ShareThis `<script>` tag) inserted into `<head>`; the post layout provides the `sharethis-inline-share-buttons` container |
| `authors` | `john: {...}` | `post.html`, `postbox.html`, `featuredbox.html` | if posts set `author` | Map of author keys; see [Authors](#authors) |
| `plugins` | archives, feed, paginate-v2, seo-tag, sitemap | Jekyll | yes | Plugins to load |
| `jekyll-archives` | categories → `archive` layout | jekyll-archives | yes | Generates `/category/NAME/` pages with `_layouts/archive.html` |
| `markdown` / `highlighter` | `kramdown` / `rouge` | Jekyll | no | Markdown engine and code highlighter (colours in `_sass/syntax.scss`) |
| `twitter`, `facebook` | demo handles | jekyll-seo-tag | no | Social card metadata; see the [jekyll-seo-tag docs](https://github.com/jekyll/jekyll-seo-tag/blob/master/docs/usage.md) |
| `exclude` | repo files | Jekyll | no | Repository files that are not published with the site |

Present in the demo config but **not read by the theme**: `meta_description`, `favicon`
(the favicon path is fixed to `/assets/images/favicon.ico` in `default.html`), `email`.

### Authors

```yaml
authors:
  john:                       # the key posts use: author: john
    display_name: John Doe    # shown in the author box and post cards
    image: /assets/images/john.jpg
    web: http://example.com   # author name links here
    twitter: https://twitter.com/john   # "Follow" button link (a full URL)
    description: Hi, I am John Doe.     # author box text
```

`name` and `email` are also in the demo but are not read by the templates.

## Post front matter (`_posts/`)

| Key | Example | What it does |
|---|---|---|
| `layout` | `post` | Use the post layout |
| `title` | `"Ubuntu in old PC"` | Post title |
| `date` | `2017-03-15 12:00:00 +0545` | Publication date (also in the file name) |
| `categories` | `blog` or `[ Jekyll, tutorial ]` | Category links, related posts and `/category/NAME/` archives |
| `author` | `john` | Key into `authors` in `_config.yml`; enables the author box |
| `cover` | `assets/images/1.jpg` | Cover image on cards and at the top of the post (path relative to the site root, no leading slash) |
| `featured` | `true` | Show the post in the home page's "Featured" row instead of the post grid |
| `last_modified_at` | `2019-01-01` | Adds "(Updated: …)" next to the date |
| `description` | `"…"` | Meta description for the page |
| `image` | `assets/images/1.jpg` | Only used by jekyll-seo-tag (social preview image) and `share.html` |
| `permalink` | `/blog/my-post/` | Custom URL for this post |

## Page front matter

| Key | Example | What it does |
|---|---|---|
| `layout` | `page` | Use the page layout |
| `title` | `About` | Page heading and `<title>` |
| `comments` | `true` | Show Disqus comments under the page |
| `description` | `"…"` | Meta description |

## Notes

1. **Logo:** `default.html` only shows the logo image when `logo` is literally `true`, and
   then uses `true` as the path. With a path (as in the demo), the text brand is shown.
   The text brand is the site `name`.
2. **Google Analytics:** `analytics.html` adds GA4 (gtag.js) only when `google_analytics`
   is set and the site is built with `JEKYLL_ENV=production`, so local previews aren't
   tracked.
3. **Things in the demo config that don't take effect:**
   - `permalinks: pretty`: Jekyll's key is `permalink` (singular), so posts use the default
     date URLs (`/blog/2017/03/15/name.html`).
   - `social:` is followed by unindented `name:` and `links:`, so `social` is empty and
     `name` / `links` are top-level keys (the second `name` has the same value).
   - No `timezone` is set, so dates are rendered in UTC: a post dated
     `2018-10-03 00:00:00 +0545` is published under `/2018/10/02/`.
