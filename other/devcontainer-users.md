# Devcontainer Users And remoteUser

`remoteUser` controls which Linux user the editor, terminals, lifecycle commands, and many tools use inside the devcontainer.

It is not required to use `vscode` specifically. The right value depends on the image and Dockerfile.

## Why `vscode` Is Common

Many Microsoft devcontainer base images create a non-root user named `vscode`. Because of that, many examples and templates use:

```json
{
  "remoteUser": "vscode"
}
```

This is a convention, not a universal requirement.

## Other Users Are Fine

Some official language images already include a suitable non-root user.

For example, official Node images include a `node` user. A Node-based devcontainer can use:

```json
{
  "remoteUser": "node"
}
```

This avoids creating an extra user when the image already has one.

## What To Check

The selected user should:

- exist in the image
- have a writable home directory
- be able to write to needed tool directories, caches, and package manager prefixes
- be able to write to the mounted workspace when the project workflow requires it
- match any persisted home-directory mounts, such as `/home/vscode/.codex` or `/home/node/.codex`

If a lifecycle script installs tools into a user-owned directory, make sure the directory is owned by the same user that runs the devcontainer.

## Avoid Running As Root

Avoid running the devcontainer as `root` by default.

Using a non-root user is safer and closer to normal development environments. It also catches permission problems earlier, especially when files are mounted from the host workspace.

Use `root` only when the workflow has a specific need for it. If a command needs elevated permissions during image build, put it in the `Dockerfile` while the build is running as root, then switch back to a non-root user for the running devcontainer.

## Quick Debug Commands

Inside the devcontainer, check the active user and home directory:

```sh
whoami
id
echo "$HOME"
```

Check whether a target directory is writable:

```sh
test -w "$HOME" && echo "home is writable"
test -w /workspace && echo "workspace is writable"
```
