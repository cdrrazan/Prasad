# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
No versions have been tagged yet.

## [Unreleased]

### Added

- GitHub Actions CI that builds the site with `JEKYLL_ENV=production`.
- Dependabot for Bundler and GitHub Actions.
- `CONTRIBUTING.md`, `SECURITY.md`, issue forms, pull request template and `CODEOWNERS`.
- `.editorconfig` and `.gitattributes` (LF normalisation, vendored libraries marked).
- `docs/ARCHITECTURE.md`, `docs/CONFIGURATION.md` and `docs/DEPLOYMENT.md`.
- Comment headers in every layout and include, and comments in `theme.js` and the
  stylesheets.
- `exclude:` list in `_config.yml` so repository files aren't published with the site.

### Changed

- README rewritten: install methods, configuration reference, customization guide.
- Code of Conduct updated to Contributor Covenant 2.1; contact is now github@rajan.dev.
- GitLab Pages pipeline uses the `ruby:3.2` image.
- Demo URL is now https://prasad.theme.rsynk.com.

### Fixed

- Theme setup page: Jekyll version, search library and include paths, the `cover:`
  front matter key, `baseurl` advice for root sites, plugin install instructions, and
  a typo.

### Removed

- `LICENSE.txt`, an outdated duplicate of `LICENSE`.
- README.md, LICENSE, CODE_OF_CONDUCT.md and the demo screenshots are no longer copied
  into the built site.
