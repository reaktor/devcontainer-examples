# Ports And Services

Examples in this repository do not define ports by default because target projects use different app ports.

## Forward App Ports

After copying an example into `.devcontainer/`, add `forwardPorts` to `devcontainer.json` when the project has known development ports:

```json
{
  "forwardPorts": [3000, 5173]
}
```

Common examples:

- Next.js: `3000`
- Vite: `5173`
- ASP.NET Core: `5000`, `5001`, or project-specific ports

Use the ports that the project actually listens on.

## Connect To Compose Services

Inside the app container, use the Compose service name as the host name.

For PostgreSQL examples in this repository:

```text
postgresql://postgres:postgres@postgres:5432/app
```

For Redis examples:

```text
redis://redis:6379
```

The host names are `postgres` and `redis` because those are the service names in `docker-compose.yml`.

## From The Host Machine

Service ports are not automatically published to the host unless the Compose file or devcontainer tool exposes them.

For application servers running inside the app container, prefer `forwardPorts` in `devcontainer.json`.

For database tools running on the host machine, add explicit Compose `ports` mappings only when needed. Example:

```yaml
services:
  postgres:
    ports:
      - "5432:5432"
```

Avoid publishing database ports by default in shared examples unless the example is specifically teaching host-side database access.
