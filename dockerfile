# Slim Debian-based Ruby image (not Alpine) for better native extension support
FROM ruby:3.3-slim

WORKDIR /app

# build-essential: native gems (eventmachine, google-protobuf, ffi); git: used inside the dev container
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends build-essential git && \
    rm -rf /var/lib/apt/lists/*

# Copy only the gem manifests so this layer is cached until the Gemfile changes.
# The site source itself is bind-mounted by the dev container, not copied.
COPY Gemfile Gemfile.lock ./
RUN bundle install
