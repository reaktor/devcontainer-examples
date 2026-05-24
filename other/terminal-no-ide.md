# Terminal / No IDE

Use the [Dev Container CLI](https://github.com/devcontainers/cli) to start a devcontainer and get a shell without any IDE. It runs the full lifecycle — builds the image, starts Compose services, runs `postCreateCommand` and `postStartCommand` — exactly as VS Code would.

Install it once:

```sh
npm install -g @devcontainers/cli
```

Start the container from the repository root:

```sh
devcontainer up --workspace-folder .
```

Open a shell inside the running container:

```sh
devcontainer exec --workspace-folder . bash
```

From there, run any editor available in the container. If your team uses Neovim, add it to the `Dockerfile` or install it via a Feature so it is available on first exec:

```json
{
  "features": {
    "ghcr.io/devcontainers/features/neovim:1": {}
  }
}
```

`customizations` keys (`vscode`, `jetbrains`, etc.) have no effect when using the CLI — no client attaches to install extensions. Everything that matters for a terminal workflow happens through lifecycle scripts, Features, and the `Dockerfile`.

## Neovim Plugin

[devcontainer.nvim](https://github.com/esensar/nvim-dev-container) is a community Neovim plugin that wraps the Dev Container CLI. It lets you run `devcontainer up`, exec into the container, and open Neovim inside it directly from a Neovim command, without leaving the terminal.
