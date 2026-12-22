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

## Dependency Folders On macOS

On macOS, a bind mounted workspace is slower per file than container storage. Large dependency folders such as `node_modules` make this noticeable. A named volume over that one folder keeps it on container storage:

```json
{
  "mounts": [
    "source=node-modules-ProjectName,target=/workspace/node_modules,type=volume"
  ]
}
```

A new volume at this path is owned by `root`. If the image has `sudo`, fix the owner in `post-create.sh` before installing dependencies:

```sh
sudo chown "$(id -u):$(id -g)" /workspace/node_modules
```

If the image has no `sudo`, create `/workspace/node_modules` in the `Dockerfile` and set its owner there. A new volume copies that ownership.

The volume hides any `node_modules` folder that exists on the host. Dependencies installed in the container are not visible to host tools.

You can also stop VS Code from watching generated folders:

```json
{
  "customizations": {
    "vscode": {
      "settings": {
        "files.watcherExclude": {
          "**/node_modules/**": true,
          "**/dist/**": true
        }
      }
    }
  }
}
```

## Common Problems

If files are created as `root`, check whether the devcontainer is running as `root` or whether a lifecycle script uses elevated permissions.

If a cache path is not writable, make sure the `Dockerfile` creates the directory and sets ownership for the same user that runs the devcontainer.

If a mount path breaks after copying an example, confirm that `devcontainer.json`, `docker-compose.yml`, and `Dockerfile` paths still make sense from inside `.devcontainer/`.

Do not mount host directories containing secrets unless every tool in the container should be allowed to read them.
