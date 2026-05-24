# IDE Compatibility

`devcontainer.json` is read by multiple editors and platforms, but each one handles IDE-specific customizations differently.

The `customizations` section in `devcontainer.json` is namespaced per tool. Settings under an unrecognized key are ignored, so VS Code settings do not break JetBrains and vice versa. Lifecycle hooks, Features, and `mounts` work the same way regardless of which client opens the container.

## VS Code

`customizations.vscode` is the reference implementation. Extensions are VS Code Marketplace IDs.

```json
{
  "customizations": {
    "vscode": {
      "extensions": ["dbaeumer.vscode-eslint", "esbenp.prettier-vscode"],
      "settings": {
        "editor.formatOnSave": true
      }
    }
  }
}
```

## VS Code-Based Editors

Several editors are built on VS Code and share its devcontainer implementation. `customizations.vscode` applies to all of them with no extra configuration needed.

**Cursor** — built on VS Code; devcontainer support is identical to VS Code.

**Antigravity** — Google's AI agent execution environment, also built on VS Code. Add the extension ID `"google.antigravity"` and set the workspace mode so agents operate inside the container rather than on the host:

```json
{
  "customizations": {
    "vscode": {
      "extensions": ["google.antigravity"],
      "settings": {
        "antigravity.workspaceMode": "container",
        "antigravity.allowedTools": ["bash", "fileEdit", "webSearch"]
      }
    }
  }
}
```

`antigravity.allowedTools` restricts which agent operations are permitted inside the container and is worth setting explicitly when the devcontainer is shared across a team.

## JetBrains IDEs

JetBrains IDEs (IntelliJ IDEA, GoLand, WebStorm, PyCharm, Rider, and others) open devcontainers through JetBrains Gateway, which connects a thin local client to the IDE backend running inside the container. The `customizations.jetbrains` key applies to all of them.

`customizations.vscode` is ignored. Use `customizations.jetbrains` to install JetBrains plugins:

```json
{
  "customizations": {
    "jetbrains": {
      "plugins": ["com.intellij.lang.jsgraphql", "org.rust.lang"]
    }
  }
}
```

Plugin IDs come from [JetBrains Marketplace](https://plugins.jetbrains.com). Open the plugin page and look for the **Plugin ID** field on the **Versions** tab.

`postCreateCommand`, `postStartCommand`, and other lifecycle hooks run normally. Features and Compose services work the same way as with VS Code.

## GitHub Codespaces

GitHub Codespaces reads the same `devcontainer.json` from the repository and builds the container on a GitHub-hosted VM.

`customizations.vscode` extensions are installed as usual. For settings that should only apply inside Codespaces, use `customizations.codespaces`:

```json
{
  "customizations": {
    "codespaces": {
      "openFiles": ["README.md"]
    }
  }
}
```

Features work the same way. Secrets are set in GitHub repository or organization settings (Settings → Secrets and variables → Codespaces), not in `.env` files. The secret names are available as environment variables inside the container.

Port forwarding in Codespaces is automatic for ports that the container listens on. `forwardPorts` in `devcontainer.json` still works and is the right way to make forwarding consistent across environments.

## Zed

Zed supports devcontainers through its own remote development feature. Zed extensions are distinct from VS Code extensions and are identified by their slug from the [Zed extension registry](https://zed.dev/extensions).

Use `customizations.zed` to install Zed extensions:

```json
{
  "customizations": {
    "zed": {
      "extensions": ["rust", "toml", "prettier"]
    }
  }
}
```

`customizations.vscode` is ignored by Zed. Lifecycle hooks, Features, and Compose services work the same way as with other clients.

Zed's devcontainer support is newer than VS Code's and continues to evolve. Check the [Zed devcontainer documentation](https://zed.dev/docs/remote-development) for the current state of supported fields.

## Notes

- Multiple `customizations` keys can coexist in one `devcontainer.json`. Each client reads only its own namespace.
- Extensions installed through `customizations` are added to the container by the client when it attaches. They are not installed by the container image itself.
- If an extension or plugin is essential for everyone using a particular editor, document the IDE assumption in the example's own `README.md` so users know what to expect.
