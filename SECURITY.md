# Security Policy

## Supported versions

Prasad is a Jekyll theme without tagged releases. Security fixes land on the
`master` branch; please make sure you are on the latest `master` before
reporting.

| Version | Supported |
|---|---|
| latest `master` | ✅ |
| older commits / forks | ❌ |

## Reporting a vulnerability

Please **do not open a public issue** for security problems.

Report privately through either:

- [GitHub private vulnerability reporting](https://github.com/cdrrazan/prasad/security/advisories/new), or
- email to [github@rajan.dev](mailto:github@rajan.dev).

Include what you found, the affected file(s) and steps to reproduce. You can
expect an acknowledgement within a few days; once a fix is available it will be
pushed to `master` and noted in the [CHANGELOG](CHANGELOG.md).

## Scope

The theme is static HTML, Liquid, CSS and JavaScript. Relevant reports include
cross-site scripting through theme templates or `assets/js/`, and issues in the
bundled or CDN-loaded third-party scripts (jQuery, Simple-Jekyll-Search,
Masonry, Bootstrap, Tether, three.js, vanta.js). Vulnerabilities in Jekyll itself or its plugins should be
reported to those projects.
