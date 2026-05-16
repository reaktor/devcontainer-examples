FROM node:24-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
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
    && corepack enable \
    && mkdir -p /home/node/.npm-global \
    && chown -R node:node /home/node/.npm-global /home/node \
    && rm -rf /var/lib/apt/lists/*

USER node
