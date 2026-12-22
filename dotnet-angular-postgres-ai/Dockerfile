FROM mcr.microsoft.com/dotnet/sdk:10.0 AS dotnet-sdk

FROM mcr.microsoft.com/devcontainers/base:debian-12

ARG NODE_VERSION=24.24.0
ARG YARN_VERSION=1.22.22

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    COREPACK_ENABLE_DOWNLOAD_PROMPT=0 \
    DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1 \
    DOTNET_SKIP_WORKLOAD_MIGRATION=1 \
    DOTNET_WORKLOAD_DISABLE_MANIFEST=1 \
    DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=true \
    DOTNET_CLI_USE_MSBUILD_SERVER=0 \
    MSBUILDDISABLENODEREUSE=1 \
    UseSharedCompilation=false \
    NPM_CONFIG_PREFIX=/home/vscode/.npm-global \
    PATH=/home/vscode/.npm-global/bin:/usr/share/dotnet:${PATH} \
    PROTOBUF_PROTOC=/usr/bin/protoc

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bubblewrap \
        ca-certificates \
        curl \
        gnupg \
        openssh-client \
        postgresql-client \
        protobuf-compiler \
        python3 \
        ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc \
    && chmod a+r /etc/apt/keyrings/docker.asc \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
        > /etc/apt/sources.list.d/docker.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        docker-buildx-plugin \
        docker-ce-cli \
        docker-compose-plugin \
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
    && npm install -g @angular/cli

USER root

RUN ln -sf /home/vscode/.npm-global/bin/ng /usr/local/bin/ng

USER vscode
