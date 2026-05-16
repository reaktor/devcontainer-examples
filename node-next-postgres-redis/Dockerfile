FROM node:24-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV NEXT_TELEMETRY_DISABLED=1
ENV NPM_CONFIG_CACHE=/home/node/.npm-cache
ENV NPM_CONFIG_PREFIX=/home/node/.npm-global
ENV PATH=/home/node/.npm-global/bin:${PATH}

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        ca-certificates \
        curl \
        git \
        openssh-client \
        postgresql-client \
        procps \
        redis-tools \
    && corepack enable \
    && mkdir -p /home/node/.npm-cache /home/node/.npm-global /workspace/.next/cache \
    && chown -R node:node /home/node/.npm-cache /home/node/.npm-global /home/node /workspace \
    && rm -rf /var/lib/apt/lists/*

USER node
