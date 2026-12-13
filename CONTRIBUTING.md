# Contributing to Prasad

Thanks for helping improve Prasad! Bug reports, fixes, docs and new features are all welcome.

## Getting set up

You need **Ruby 3.4** (the exact version is in [`.ruby-version`](.ruby-version)) and Bundler.

```bash
git clone https://github.com/cdrrazan/prasad.git
cd prasad
bundle install
bundle exec jekyll serve
```

The site is served at <http://localhost:4000> and rebuilds when you save a file.

## Branches and commits

- Branch from `master` and name branches by type: `feat/<short-name>`, `fix/<short-name>`,
  `docs/<short-name>`, `chore/<short-name>`.
- Use [Conventional Commits](https://www.conventionalcommits.org/):
  `feat:`, `fix:`, `docs:`, `style:`, `refactor:`, `chore:`, `ci:`, `build:`.
  Example: `fix(search): escape titles in lunr results`.
- Keep each commit to one concern.

## Pull requests

1. Lint, run the specs and build the site: `bundle exec standardrb`, `bundle exec rspec`
   and `bundle exec jekyll build` (this is what CI runs).
2. Check visual changes in a browser with `bundle exec jekyll serve`.
3. Update the [README](README.md) or [`docs/`](docs/) if you add or change config keys,
   layouts, includes or front matter.
4. Add a line under **Unreleased** in [`CHANGELOG.md`](CHANGELOG.md).
5. Open the PR against `master` and fill in the template.

## Code style

The Ruby in `spec/` is linted with [Standard](https://github.com/standardrb/standard)
(CI runs it):

```bash
bundle exec standardrb         # check
bundle exec standardrb --fix   # safe autocorrect
```

Everything else follows [`.editorconfig`](.editorconfig) (UTF-8, LF, 2-space
indentation) and the conventions already in the code:

| Area | Convention |
|---|---|
| Layouts and includes | `snake_case.html` (e.g. `related_posts.html`), with a Liquid `{%- comment -%}` header describing purpose and the variables it reads |
| Liquid | Read settings from `site.*` (`_config.yml`) and `page.*` (front matter); don't hard-code URLs, prefix links with `{{ site.baseurl }}` |
| JavaScript (`assets/js/theme.js`) | `camelCase` variables and functions, plain JavaScript (no jQuery) |
| CSS | Put theme customisations in `assets/css/user.css`; leave the vendored `theme.css` and minified libraries untouched |

Third-party files (`search.js` (Simple-Jekyll-Search),
`lunr.js`, `theme.css`)
are vendored; update them only by replacing them with a new upstream release.

## Tests

The specs in `spec/` use RSpec and Nokogiri. They build the site with Jekyll into a
temporary directory (once per configuration they need) and check the generated files:
pages, feed, sitemap, pagination, the CDN assets and their SRI attributes, and the
analytics and Disqus snippets with and without their config keys.

```bash
bundle config set --local with test   # once: the :test group is optional
bundle install
bundle exec rspec
```

CI runs Standard, the specs and a production `bundle exec jekyll build` on every push
and pull request. Add or update a spec when you change a layout, include or config key.

## Reporting bugs and security issues

- Bugs and feature ideas: [open an issue](https://github.com/cdrrazan/prasad/issues/new/choose).
- Security problems: report privately, see [SECURITY.md](SECURITY.md).

Everyone taking part is expected to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Supporting the project

If Prasad saves you time, you can support its development on
[Ko-fi](https://ko-fi.com/digitonX).
