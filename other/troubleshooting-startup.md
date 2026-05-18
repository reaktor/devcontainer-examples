# Troubleshooting Startup

When a devcontainer fails to build, start, or attach, narrow the problem before changing the setup.

Most failures are caused by invalid JSON, broken Docker build steps, wrong Compose paths, missing scripts, permissions, or services that are not ready yet.

## Check The Devcontainer Logs

Use the editor's Dev Containers logs first. In VS Code, open the command palette (Command + Shift + P) and run:

```text
Dev Containers: Show Container Log
```

If lifecycle scripts write logs into `.devcontainer/`, inspect those files too:

```sh
ls -la .devcontainer/*.log
```

## Validate `devcontainer.json`

Run this from the repository root after copying an example into `.devcontainer/`:

```sh
jq empty .devcontainer/devcontainer.json
```

If `jq` is not installed, use another JSON validator before rebuilding.

## Validate Compose

For Compose-based examples:

```sh
docker compose -f .devcontainer/docker-compose.yml config
```

This catches YAML errors, missing files, and invalid Compose structure before the devcontainer tool runs the full startup flow.

## Check Shell Scripts

If the example has lifecycle scripts:

```sh
bash -n .devcontainer/scripts/*.sh
```

Also check that scripts are executable when the workflow calls them directly:

```sh
ls -la .devcontainer/scripts
```

## Rebuild Cleanly

If package installs, image layers, or tool versions look stale, rebuild the container.

For Docker Compose examples, you can also rebuild the image directly:

```sh
docker compose -f .devcontainer/docker-compose.yml build --no-cache app
```

Use `--no-cache` when you specifically need to rule out stale image layers. Normal rebuilds are usually faster without this flag.

## Check Services

If the app container starts but database or cache checks fail, inspect service status:

```sh
docker compose -f .devcontainer/docker-compose.yml ps
```

Open service logs:

```sh
docker compose -f .devcontainer/docker-compose.yml logs postgres
docker compose -f .devcontainer/docker-compose.yml logs redis
```

Use the service names from the copied Compose file.

## Reset Local State

Named volumes survive rebuilds. If a local database, Redis instance, or cache is in a bad state, stop the Compose project and remove its volumes:

```sh
docker compose -f .devcontainer/docker-compose.yml down -v
```

This removes local container state for that Compose project. It does not remove source files bind mounted from the host workspace.

## Quick Failure Map

- JSON parse error: fix `devcontainer.json`.
- Compose config error: fix `docker-compose.yml` paths or service definitions.
- Docker build error: fix `Dockerfile` package names, commands, or network assumptions.
- Script syntax error: fix the lifecycle script and rebuild.
- Permission error: check `remoteUser`, file ownership, and writable directories.
- Service connection error: check Compose service names, health checks, and startup logs.
