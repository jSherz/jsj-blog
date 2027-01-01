# jsj-blog

A collection of snippets, tips and reflections on what worked and more importantly, what didn't.

Proudly powered by [Jekyll](https://jekyllrb.com/).

## Read the blog

Unless you're a big fan of raw Markdown, you can view the blog at [https://jsherz.com](https://jsherz.com).

## Developing and publishing

Install rbenv and then Ruby version 3.4.13

```bash
rbenv install 3.4.13
```

To run a development server on port 4000, use:

```bash
bundle install
bundle exec jekyll serve
```

To build the assets ready to upload to your favourite CDN:

```bash
bundle exec jekyll build
```

Merging to `main` publishes the site: the [GitHub Actions workflow](.github/workflows/github-actions-deploy.yml) builds it, syncs `_site/` to S3 and invalidates the CloudFront cache. Pull requests are built but not deployed.
