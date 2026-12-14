# Pinned to an old base on purpose, so Krino has real findings to triage.
FROM ruby:3.2.3-slim-bookworm@sha256:0d7326044980c6c4707af9a4de7c441df38794d35ca8e69eebc84983c578646b

LABEL org.opencontainers.image.base.name="docker.io/library/ruby:3.2.3-slim-bookworm" \
      org.opencontainers.image.source="https://github.com/krino-demo/checkout-service"

WORKDIR /srv
COPY server.rb ./
USER nobody
CMD ["ruby", "server.rb"]
