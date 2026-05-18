# Workspace Mounts And Permissions

Most devcontainer examples mount the target repository into the container as the workspace.

The mount path and the container user must agree with how tools write files, caches, and generated output.

## Workspace Folder

`workspaceFolder` tells the editor where the project lives inside the container:

```json
{
  "workspaceFolder": "/workspace"
}
```

The examples in this repository commonly use `/workspace` because it is short and easy to reference from scripts.

## Compose Workspace Mount

In Docker Compose examples, the app service usually bind mounts the target repository:

```yaml
services:
  app:
    volumes:
      - ..:/workspace:cached
```

After copying an example into `.devcontainer/`, `..` points at the repository root.

The `:cached` suffix is commonly used on macOS to improve bind mount performance. On Linux it is usually harmless, but the exact behavior depends on the container runtime.

## Bind Mounts Vs Named Volumes

Use bind mounts for source code that should stay on the host machine:

```yaml
volumes:
  - ..:/workspace:cached
```

Use named volumes for local container state that should survive rebuilds but should not be committed:

```yaml
volumes:
  - npm-cache:/home/node/.npm-cache

volumes:
  npm-cache:
```

Good named volume candidates include package manager caches, database data, Redis data, and AI authentication directories.

## Permissions

The devcontainer user should be able to write to the workspace when the development workflow creates files.

Check inside the devcontainer:

```sh
whoami
id
test -w /workspace && echo "workspace is writable"
```

If a tool writes to a user home directory, check that path too:

```sh
echo "$HOME"
test -w "$HOME" && echo "home is writable"
```

## Cache Directories

Package managers and build tools often write large cache directories.

For Node examples, useful cache paths include:

```text
/home/node/.npm-cache
/workspace/.next/cache
```

For a different `remoteUser`, adjust the home-directory path. For example, use `/home/vscode/...` when `remoteUser` is `vscode`.

## Common Problems

If files are created as `root`, check whether the devcontainer is running as `root` or whether a lifecycle script uses elevated permissions.

If a cache path is not writable, make sure the `Dockerfile` creates the directory and sets ownership for the same user that runs the devcontainer.

If a mount path breaks after copying an example, confirm that `devcontainer.json`, `docker-compose.yml`, and `Dockerfile` paths still make sense from inside `.devcontainer/`.

Do not mount host directories containing secrets unless every tool in the container should be allowed to read them.
