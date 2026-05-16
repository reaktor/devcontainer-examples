# Resetting Compose State

Docker Compose examples often use named volumes for local service data. These volumes survive container rebuilds.

That is useful for normal development, but it can be confusing when you want a clean database, clean Redis state, or clean caches.

## Reset One Copied Example

From the target repository root, run:

```sh
docker compose -f .devcontainer/docker-compose.yml down -v
```

This stops the services and removes the named volumes used by that Compose project.

Then rebuild or reopen the devcontainer.

## Reset Without Removing Volumes

To stop services without deleting data:

```sh
docker compose -f .devcontainer/docker-compose.yml down
```

Use this when you only want to restart the stack.

## What Gets Removed

The `-v` flag removes named volumes declared by the Compose file, such as:

- `postgres-data`
- `redis-data`
- `npm-cache`
- `next-cache`

It does not remove project files mounted from the host workspace.

## Check Volumes

To list Docker volumes:

```sh
docker volume ls
```

To remove a specific volume manually:

```sh
docker volume rm <volume-name>
```

Prefer `docker compose ... down -v` when possible because it targets the volumes for one Compose project.
