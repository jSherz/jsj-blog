# CLAUDE.md

## What this is

`jsj-blog` is the Jekyll source of the blog at https://jsherz.com (snippets, tips and reflections).

## Where things are

- `_posts/` published posts (`YYYY-MM-DD-title.markdown`); `_drafts/` unpublished drafts
- `_layouts/`, `_includes/`, `_sass/`, `css/`, `assets/` templates, styles and static files
- `_config.yml` site settings and plugins; `index.html`, `archive.html`, `feed.xml` top-level pages
- `.github/workflows/github-actions-deploy.yml` builds the site, and on `main` syncs `_site/` to S3 and invalidates CloudFront
- Ruby 3.4.13 (`.ruby-version`, `Gemfile`); install with `bundle install`

## Commands

- `bundle exec jekyll serve` runs a dev server on port 4000
- `bundle exec jekyll build` builds into `_site/` (not committed). This is the only check CI runs, and it must pass before you open a pull request

## Rules

- `bundle exec jekyll build` must pass.
- Merging to `main` deploys the live site, so treat every merge as a release.
- Do not change the meaning of published posts unless the issue asks for it.
