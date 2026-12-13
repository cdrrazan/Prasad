# CLAUDE.md

Project instructions for Claude Code. Follow everything here unless Rajan says otherwise in the session.

> Keep this file short and current. When a command or convention changes, update this file in the same commit. Personal, uncommitted overrides go in `CLAUDE.local.md` (gitignored).
>
> *Template source: `~/.claude/templates/CLAUDE.md`. Its rules mirror `~/.claude/rules/dev.md`; change both together.*

## Project

- **Name:** Prasad
- **What it is:** A free, MIT-licensed Jekyll theme for developer portfolios and blogs: portfolio home page with a vanta.js hero, featured posts, paginated post cards, category archives, search, Disqus and SEO tags.
- **Repo:** `cdrrazan/Prasad` · **Visibility:** public
- **Stack:** Ruby 3.4.13 · Jekyll 4.4.1 · Liquid + SCSS (Dart Sass) · Bootstrap 5.3.9 (CDN) · plain JavaScript · RSpec 3.13 + Nokogiri · Standard 1.57
- **Live / demo:** https://prasad.theme.rsynk.com (Cloudflare Pages, built from `master`)
- **Author:** Rajan Bhattarai (@cdrrazan) · github@rajan.dev

## Where planning lives

- **Tickets:** GitHub issues on `cdrrazan/Prasad`

Read freely. Creating, moving, completing or commenting needs Rajan's OK for that item.

## Commands

```bash
bundle config set --local with test   # once: the :test group (rspec, nokogiri, standard) is optional
bundle install                        # install gems
bundle exec jekyll serve              # run locally at http://localhost:4000
bundle exec rspec                     # tests: build the site and check the generated HTML
bundle exec standardrb                # lint the Ruby in spec/
bundle exec standardrb --fix          # safe autocorrect
JEKYLL_ENV=production bundle exec jekyll build   # production build into _site/
```

CI (`.github/workflows/ci.yml`, and `.gitlab-ci.yml` on GitLab) runs Standard, the specs and a production build.

## How to work in this repo

1. **TDD with RSpec.** When a layout, include or config key changes, add or update a spec in `spec/` first (the specs build the site and inspect it with Nokogiri), then change the theme.
2. **Before finishing any task:** specs pass, Standard is clean, the site builds, and docs are updated (README, `docs/`, CHANGELOG `Unreleased`) if behaviour, config keys, layouts or includes changed.
3. **Commit only when Rajan asks** ("commit", "commit this"; an approved `/rsynk-dev-ship` plan counts), then in small, atomic commits. If Rajan says "don't commit", "I'll commit" or "review only", leave changes unstaged and hand back suggested commit messages instead. One concern per commit, using Conventional Commits:
   `feat:` `fix:` `refactor:` `test:` `docs:` `style:` `chore:` `build:` `ci:` `perf:`
   Example: `fix(search): escape titles in search results`
4. **Branches:**
   - **Base branch:** `develop` if it exists on origin, else the default branch, which here is `master`.
     `BASE=$(git ls-remote --exit-code --heads origin develop >/dev/null 2>&1 && echo develop || echo master)`
   - **Never commit directly to `develop` or `master`.** Always: create branch → commit → push → open a PR into `$BASE`. Only exception: Rajan explicitly says "commit to main/master"; then commit and push there that one time.
   - **Branch name:** `type/TICKET-desc`, or `type/desc` when there's no ticket. `type` is the Conventional Commit type.
   - **Push and PRs need Rajan's OK.** Never force-push, never merge a PR. Push over HTTPS (`https://github.com/cdrrazan/Prasad.git`); SSH isn't set up on this machine.
5. **Ask before:** adding a dependency, renaming a layout, include or `_config.yml` key (sites built on the theme rely on them), or any architectural change.
6. **Lead with one recommendation** and its reason; Rajan confirms decisions that shape scope or structure.
7. **Don't guess.** If context is missing, ask. Never invent URLs, version history or features in docs.

## Code standards

### Naming

- **Layouts and includes:** `snake_case.html` (e.g. `related_posts.html`).
- **Ruby (specs):** `snake_case` methods/variables/files · `CamelCase` modules · `SCREAMING_SNAKE_CASE` constants at module level only (in example groups use `let`).
- **JavaScript (`assets/js/theme.js`):** `camelCase` functions/variables, `UPPER_SNAKE_CASE` constants, plain JavaScript (no jQuery).
- **Names should say what something is or does.** No abbreviations except well-known ones (`id`, `url`, `html`).

### Comments and docs in code

- Every layout and include starts with a Liquid `{%- comment -%}` header: what it renders and which `site.*` / `page.*` / `include.*` variables it reads.
- **YARD** on modules and public methods in `spec/support/`.
- **Inline comments explain *why*, not *what*.** No noise comments, no commented-out code.
- When you change code, update its comments in the same commit.

### Jekyll theme

- Liquid + SCSS; keep the existing design language.
- Read settings from `site.*` and `page.*`; never hard-code URLs, prefix links with `{{ site.baseurl }}`.
- Document every `_config.yml` key in `docs/CONFIGURATION.md` and the README's configuration table.
- Theme customisations go in `assets/css/user.css` / `assets/js/user.js`. `theme.css`, `search.js` and `lunr.js` are vendored: replace them only with a new upstream release.
- Repository-only files (docs, specs, CLAUDE.md...) must be in `_config.yml` → `exclude` so they aren't published.
- `bundle exec jekyll build` must pass; the demo is hosted on Cloudflare Pages.

## Required repo files

| File | Purpose |
|---|---|
| `README.md` | Badges, overview, features, tech stack, architecture (Mermaid), getting started, install methods, configuration, customization, structure, support, license, author |
| `LICENSE` | MIT |
| `CONTRIBUTING.md` | Setup, branching, commit style, code style, tests |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v2.1, contact github@rajan.dev |
| `SECURITY.md` | Supported versions, private reporting |
| `CHANGELOG.md` | Keep a Changelog + SemVer. Add entries under `Unreleased` as you go. |
| `.github/PULL_REQUEST_TEMPLATE.md`, `.github/ISSUE_TEMPLATE/`, `.github/CODEOWNERS`, `.github/FUNDING.yml` | Community and funding files |
| `.github/workflows/ci.yml`, `.github/dependabot.yml` | CI (lint, specs, build) and weekly grouped updates for Bundler and Actions |
| `.editorconfig`, `.gitignore`, `.gitattributes`, `.ruby-version` | Formatting, line endings, pinned Ruby |
| `docs/` | `ARCHITECTURE.md`, `CONFIGURATION.md`, `DEPLOYMENT.md` |

## Definition of done

- [ ] Specs written first and passing
- [ ] `bundle exec standardrb` clean
- [ ] Site builds with `JEKYLL_ENV=production`
- [ ] README / `docs/` updated if config keys, layouts or includes changed
- [ ] `CHANGELOG.md` `Unreleased` entry for user-facing changes
- [ ] Atomic Conventional Commits, no secrets committed
- [ ] CI green

## Never

- Commit secrets or credentials
- Force-push, or commit directly to `develop` / `master` (unless Rajan explicitly says so)
- Mix unrelated changes in one commit
- Add dependencies without asking
- Write placeholder images, fake badges, or invented docs content
- Rename layouts, includes or `_config.yml` keys without explicit approval
- Start, stop or restart servers or background processes unless asked
