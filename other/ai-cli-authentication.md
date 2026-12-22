# AI CLI Authentication

Several examples install terminal AI tools during container creation:

- Codex CLI: `@openai/codex`
- Claude Code CLI: `@anthropic-ai/claude-code`

The tools are installed inside the devcontainer. Authentication is still user-specific and must be done by each developer.

## Sign In

Open a terminal inside the running devcontainer and run:

```sh
codex
```

Then follow the CLI sign-in flow.

For Claude Code, run:

```sh
claude
```

Then follow the CLI sign-in flow.

## Check Installation

Run:

```sh
codex --version
claude --version
```

If either command is missing, rebuild the devcontainer. In the examples that install AI CLIs through `postCreateCommand`, the install step runs when the container is created.

## Persist Authentication Across Rebuilds

By default, authentication files written inside the container may be lost when the container is rebuilt or recreated. To avoid signing in again after every rebuild, mount named Docker volumes at the AI tools' home directories.

Example for a devcontainer that uses the `vscode` user:

```json
{
  "mounts": [
    "source=codex-home-ProjectName,target=/home/vscode/.codex,type=volume",
    "source=claude-home-ProjectName,target=/home/vscode/.claude,type=volume"
  ]
}
```

Replace `ProjectName` with a name that identifies the project or repository. Keep volume names specific enough that unrelated projects do not accidentally share the same AI authentication state.

The target path must match the user that runs the devcontainer:

- use `/home/vscode/.codex` and `/home/vscode/.claude` when `remoteUser` is `vscode`
- use `/home/node/.codex` and `/home/node/.claude` when `remoteUser` is `node`
- use the matching home directory for any other container user

Claude Code also keeps a `~/.claude.json` file next to the `.claude` directory, which the volume does not cover. Move it into the volume with a symlink in `post-start.sh`:

```sh
touch "${HOME}/.claude/.claude.json"
ln -sf "${HOME}/.claude/.claude.json" "${HOME}/.claude.json"
```

A new named volume is owned by `root` when its target path does not exist in the image. Create the directories in the `Dockerfile` so the volumes start with the right owner:

```Dockerfile
RUN mkdir -p /home/vscode/.codex /home/vscode/.claude \
    && chown vscode:vscode /home/vscode/.codex /home/vscode/.claude
```

After changing `mounts`, rebuild the devcontainer and sign in once. The named volumes should then survive normal rebuilds.

## Volume Considerations

AI authentication volumes can contain access tokens or other user-specific credentials. Treat them as sensitive local state.

Keep these points in mind:

- Do not bind mount a repository folder for `.codex` or `.claude`; use named Docker volumes so credentials are not committed.
- Do not reuse the same volume names across unrelated projects unless you intentionally want shared sign-in state.
- Named volumes are local to one developer's Docker environment. Each developer still needs to authenticate on their own machine.
- If permissions look wrong inside the container, check that the target path matches the devcontainer user and that the directory is writable by that user.
- Removing the Docker volumes will remove the saved authentication state and require signing in again.

To inspect or remove these volumes:

```sh
docker volume ls
docker volume rm codex-home-ProjectName
docker volume rm claude-home-ProjectName
```

## Common Fixes

If the command exists but is not signed in, run the command without `--version` and complete authentication again.

If the command does not exist after a rebuild, check that the selected example includes AI CLI installation in `devcontainer.json` or `scripts/post-create.sh`.

Do not commit personal authentication files or tokens to the repository.
