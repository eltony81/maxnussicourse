# Stage 1: Build
FROM crystallang/crystal:1.20.0 AS builder

# Install build dependencies
RUN apt-get update && apt-get install -y \
  curl \
  unzip \
  git \
  libevent-dev \
  libpcre3-dev \
  libssl-dev \
  libxml2-dev \
  libyaml-dev \
  libgmp-dev \
  zlib1g-dev \
  && rm -rf /var/lib/apt/lists/*

# Install Bun
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/root/.bun/bin:${PATH}"

WORKDIR /app

# Install shards
COPY max_nussi_video_courses/shard.yml max_nussi_video_courses/shard.lock ./
RUN shards install --production

# Install JS dependencies
COPY max_nussi_video_courses/package.json max_nussi_video_courses/bun.lock ./
RUN bun install

# Copy configuration and source for asset building
# Tailwind scanning requires .cr files, so we copy src/ and config/
COPY max_nussi_video_courses/config/ config/
COPY max_nussi_video_courses/src/ src/
RUN bun run prod

# Build the application and tasks
COPY max_nussi_video_courses/tasks.cr ./
COPY max_nussi_video_courses/db/migrations/ db/migrations/
RUN crystal build src/start_server.cr --release -o bin/app
RUN crystal build tasks.cr --release -o bin/lucky

# Stage 2: Runtime
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
  libevent-2.1-7 \
  libpcre3 \
  libssl3 \
  libxml2 \
  libyaml-0-2 \
  libgmp10 \
  ca-certificates \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy binaries and necessary runtime files
COPY --from=builder /app/bin/app /app/bin/app
COPY --from=builder /app/bin/lucky /app/bin/lucky
COPY --from=builder /app/public /app/public
COPY --from=builder /app/config /app/config

# Lucky needs these at runtime
ENV LUCKY_ENV=production
ENV PORT=8080

EXPOSE 8080

# The default command runs the web server
CMD ["/app/bin/app"]
