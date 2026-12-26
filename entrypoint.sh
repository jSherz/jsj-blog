#!/usr/bin/env bash

set -uexo pipefail

cd /usr/src/blog

bundle config set --local path vendor/bundle
bundle install
bundle exec jekyll serve --host 0.0.0.0
