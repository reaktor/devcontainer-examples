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

`remoteEnv` is a good place for editor and terminal settings such as `PATH` or `SSH_AUTH_SOCK`.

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

This keeps the value out of the committed file, but it still makes the secret available inside the container. Only pass secrets to tools that actually need them.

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
