FROM mcr.microsoft.com/dotnet/sdk:10.0 AS dotnet-sdk

FROM mcr.microsoft.com/devcontainers/base:debian-12

ARG NODE_VERSION=22.13.1
ARG YARN_VERSION=1.22.22

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    COREPACK_ENABLE_DOWNLOAD_PROMPT=0 \
    DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1 \
    DOTNET_SKIP_WORKLOAD_MIGRATION=1 \
    DOTNET_WORKLOAD_DISABLE_MANIFEST=1 \
    NPM_CONFIG_PREFIX=/home/vscode/.npm-global \
    PATH=/home/vscode/.npm-global/bin:/usr/share/dotnet:${PATH} \
    PROTOBUF_PROTOC=/usr/bin/protoc

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        apt-transport-https \
        bubblewrap \
        ca-certificates \
        curl \
        docker.io \
        gnupg \
        openssh-client \
        postgresql-client \
        protobuf-compiler \
        python3 \
        ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN arch="$(dpkg --print-architecture)" \
    && case "$arch" in \
        amd64) node_arch="x64" ;; \
        arm64) node_arch="arm64" ;; \
        *) echo "Unsupported architecture: $arch" >&2; exit 1 ;; \
    esac \
    && curl -fsSL "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-${node_arch}.tar.xz" -o /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 --no-same-owner \
    && rm /tmp/node.tar.xz \
    && corepack enable \
    && corepack install -g "yarn@${YARN_VERSION}"

COPY --from=dotnet-sdk /usr/share/dotnet /usr/share/dotnet

RUN mkdir -p /etc/dotnet /home/vscode/.npm-global \
    && printf '/usr/share/dotnet\n' > /etc/dotnet/install_location \
    && ln -s /usr/share/dotnet/dotnet /usr/local/bin/dotnet \
    && chown -R vscode:vscode /home/vscode/.npm-global

USER vscode

RUN corepack install -g "yarn@${YARN_VERSION}" \
    && npm install -g \
        @angular/cli \
        @anthropic-ai/claude-code \
        @openai/codex

USER root

RUN ln -sf /home/vscode/.npm-global/bin/ng /usr/local/bin/ng \
    && ln -sf /home/vscode/.npm-global/bin/codex /usr/local/bin/codex \
    && ln -sf /home/vscode/.npm-global/bin/claude /usr/local/bin/claude

USER vscode
