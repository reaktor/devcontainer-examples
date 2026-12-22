# Environment And Secrets

Devcontainers often need environment variables for tool paths, local service URLs, feature flags, and credentials.

Keep repeatable, non-secret configuration in devcontainer files. Keep real secrets out of the repository.

## `containerEnv` And `remoteEnv`

Use `containerEnv` for environment variables that should exist in the container process environment.

Use `remoteEnv` for variables that should be available to the editor server, integrated terminals, and tools started by the devcontainer-compatible editor.

Example:

```json
{
  "containerEnv": {
    "APP_ENV": "development"
  },
  "remoteEnv": {
    "PATH": "/home/node/.npm-global/bin:${containerEnv:PATH}"
  }
}
```

`remoteEnv` is a good place for editor and terminal settings such as `PATH`. It is also the place to forward a secret from the host.

## Forward A Secret From The Host

A devcontainer does not see the host's environment variables by default. Forward one when a tool inside the container must authenticate to an outside service. Common cases are:

- an MCP server that lets an AI agent read CI builds or issues
- a private package registry
- a CLI for a hosting or cloud provider

Forwarding keeps the token out of the repository and the image. Each developer uses their own token, so one person's access can be revoked without affecting the team.

Use `${localEnv:NAME}` in `remoteEnv` to pass a host environment variable into the devcontainer. The committed file contains only the variable name:

```json
{
  "remoteEnv": {
    "EXAMPLE_API_TOKEN": "${localEnv:EXAMPLE_API_TOKEN}"
  }
}
```

This works for image, `Dockerfile`, and Compose examples.

1. Create a token with the smallest scope the task needs. Prefer read-only.
2. Set the variable on the host, for example in a shell profile outside the repository or through a password manager CLI.
3. Start the editor from an environment that has the variable. An editor that was already open keeps its old environment.
4. Reopen the devcontainer.
5. Run the check in [Quick Checks](#quick-checks).

If the host variable is unset, the container gets an empty value and still starts. Tools that need the token then fail with their own authentication error.

Prefer `remoteEnv` over `containerEnv` or Compose `environment` for secrets. The other two store the value in the container configuration, where `docker inspect` shows it. The tradeoff is that a plain `docker exec` shell does not receive `remoteEnv` values.

Every process the editor starts can read the variable, including AI agents. Do not forward a token that an agent should not use.

## Use The Secret In An MCP Server

AI CLIs can read a forwarded token when they connect to an MCP server, so the server configuration can be committed without the token.

Claude Code reads `.mcp.json` at the repository root:

```json
{
  "mcpServers": {
    "example": {
      "type": "http",
      "url": "https://mcp.example.com/mcp",
      "headers": {
        "Authorization": "Bearer ${EXAMPLE_API_TOKEN:-}"
      }
    }
  }
}
```

Codex reads `.codex/config.toml`:

```toml
[mcp_servers.example]
url = "https://mcp.example.com/mcp"
bearer_token_env_var = "EXAMPLE_API_TOKEN"
```

If the repository ignores `.codex/`, see [Shared AI agent skills](shared-ai-skills.md#layout) for ignore rules that still allow this file to be committed.

If the MCP server supports OAuth, prefer that. No token needs to be forwarded.

## Compose Service Environment

For Docker Compose examples, service environment belongs in `docker-compose.yml`:

```yaml
services:
  app:
    environment:
      DATABASE_URL: postgresql://postgres:postgres@postgres:5432/app
```

This is fine for local placeholder values. Do not put production credentials or personal tokens in Compose files.

## Host Environment Interpolation

Compose can read variables from the host shell or from a `.env` file next to the Compose file.

Example:

```yaml
services:
  app:
    environment:
      GITHUB_TOKEN: ${GITHUB_TOKEN}
```

This keeps the value out of the committed file, but it still makes the secret available inside the container. The value is also visible in `docker inspect`. Only pass secrets to tools that actually need them, and prefer `remoteEnv` when only the editor, terminals, and AI tools need the value.

## `.env` Files

If a project uses `.env` files, commit an example file and ignore the real one:

```text
.env
.env.local
```

Commit:

```text
.env.example
```

The example file should show required variable names with safe placeholder values:

```sh
DATABASE_URL=postgresql://postgres:postgres@postgres:5432/app
GITHUB_TOKEN=
```

## What Not To Commit

Do not commit:

- access tokens
- SSH private keys
- real cloud credentials
- private registry credentials
- personal AI CLI authentication files
- full `.env` files with real values

Local development credentials for services created by the example, such as `postgres` / `postgres`, are acceptable when they are clearly placeholders and only used by local containers.

## Quick Checks

Inside the devcontainer, check whether a variable exists without printing its value:

```sh
test -n "${GITHUB_TOKEN:-}" && echo "GITHUB_TOKEN is set"
```

Check what environment a process receives:

```sh
env | sort
```

Avoid pasting full `env` output into issues, pull requests, or AI prompts because it may contain secrets.
