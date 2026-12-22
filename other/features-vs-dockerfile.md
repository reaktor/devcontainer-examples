# Features Vs Dockerfile

Devcontainers can install tools through devcontainer Features, a `Dockerfile`, lifecycle scripts, or a mix of these.

Choose the simplest option that keeps the setup understandable and repeatable.

## Use Features For Common Tools

Use devcontainer Features when a well-known tool has an official or trusted feature and the default behavior matches the project.

Example:

```json
{
  "features": {
    "ghcr.io/devcontainers/features/git:1": {}
  }
}
```

Features are useful for common developer tools such as Git, Docker CLI, GitHub CLI, language runtimes, or package managers.

## Use A Dockerfile For Image-Level Setup

Use a `Dockerfile` when the image needs operating system packages, pinned install steps, extra directories, ownership changes, or setup that should happen at image build time.

Example:

```Dockerfile
FROM node:24-bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        openssh-client \
    && rm -rf /var/lib/apt/lists/*
```

A `Dockerfile` is easier to audit when the setup needs several related steps.

## Use Lifecycle Scripts For Workspace Setup

Use `postCreateCommand` or `scripts/post-create.sh` for setup that should run after the workspace is mounted.

Good lifecycle script tasks include:

- installing user-level CLI tools into a user-owned prefix, especially AI CLIs that should be current (a cached `Dockerfile` layer keeps the version from the last image build)
- checking tool versions
- preparing workspace-local caches
- printing next-step guidance

Avoid using lifecycle scripts for base system packages when the same step belongs in the `Dockerfile`.

## Versioning

Keep version choices visible.

For base images, prefer explicit tags such as:

```Dockerfile
FROM node:24-bookworm-slim
```

For global tools, pin versions when the project needs reproducibility. Use floating versions only when the example intentionally wants the latest compatible release.

For Features, the version in the reference controls how much can change. `:1` accepts any 1.x release and `:1.2.3` pins one release. Some devcontainer tools also write a `devcontainer-lock.json` file that records the exact digest. Commit it when the team wants identical Feature versions.

## Tradeoffs

Features:

- are compact in `devcontainer.json`
- reduce custom shell scripting
- depend on the feature implementation and version

Dockerfiles:

- make image setup explicit
- are good for combining packages and file permissions
- require image rebuilds after changes

Lifecycle scripts:

- can see the mounted workspace
- are good for user-level setup
- run later than image build and can make startup slower

## Practical Rule

Start with an image and Features for simple examples.

Move to a `Dockerfile` when setup becomes multi-step, needs package installation, or needs ownership and directory preparation.

Move repeated lifecycle commands into scripts when inline JSON commands become hard to read.
