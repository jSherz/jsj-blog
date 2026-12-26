FROM ruby:3.4.13-slim

RUN mkdir -p /usr/src/blog && \
    apt-get update && \
    apt-get install build-essential --yes

COPY entrypoint.sh /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
