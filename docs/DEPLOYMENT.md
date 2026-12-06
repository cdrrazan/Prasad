# Deployment

Prasad builds to a static site in `_site/` with `bundle exec jekyll build`. Any static
host works; the repository ships configuration for GitLab Pages.

## Build locally

```bash
bundle install
JEKYLL_ENV=production bundle exec jekyll build
```

Set `url` (and `baseurl` if the site lives in a subfolder) in `_config.yml` first; see
[CONFIGURATION.md](CONFIGURATION.md).

## GitLab Pages (`.gitlab-ci.yml`)

The included pipeline uses the `ruby:3.2` image and runs `bundle install` before each job:

| Job | Runs on | Command | Result |
|---|---|---|---|
| `test` | every branch except `master` | `bundle exec jekyll build -d test` | Build check; the output is kept as a job artifact |
| `pages` | `master` | `bundle exec jekyll build -d public` | Deploys `public/` to GitLab Pages |

`JEKYLL_ENV=production` is set for both jobs. Push the repository to GitLab and the
`pages` job publishes the site.

## GitHub Pages

GitHub Pages' built-in build uses Jekyll 3 with a fixed plugin list that doesn't include
jekyll-archives, so it can't build this theme as-is. Build with GitHub Actions instead
(Settings → Pages → Source: GitHub Actions) and publish `_site/`. The CI workflow in
`.github/workflows/ci.yml` already runs the build, but does not deploy.

## Netlify and other static hosts

Use `bundle exec jekyll build` as the build command and `_site` as the publish
directory. Netlify reads the Ruby version from `.ruby-version`.
