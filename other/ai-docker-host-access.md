# AI Access To Docker

Tools inside a devcontainer, including AI coding agents, may need Docker to build images, run integration tests, or read logs from other containers.

There are two Docker daemons a devcontainer can use:

- An inner daemon runs inside the devcontainer. It cannot see containers that run on the host.
- The host daemon runs outside the devcontainer. Using it lets tools inspect and control containers that already run on the host.

Choose the smallest option that covers the workflow. Do not add Docker access to shared examples by default unless the example is specifically about Docker workflows.

## Inner Daemon Only

Use this for image builds, tests that start containers (such as Testcontainers), and other work that does not need the host's containers.

Add the Docker-in-Docker Feature to `.devcontainer/devcontainer.json`:

```json
{
  "features": {
    "ghcr.io/devcontainers/features/docker-in-docker:4": {}
  }
}
```

The Feature installs the Docker CLI and starts the daemon. The host socket is not mounted.

## Host Daemon Only

Use this when the application runs in separate host containers and tools need to read their logs or restart them.

```json
{
  "features": {
    "ghcr.io/devcontainers/features/docker-outside-of-docker:1": {}
  }
}
```

The Feature installs the Docker CLI and mounts the host socket. It also makes the socket usable by a non-root user, which a plain bind mount of `/var/run/docker.sock` often does not.

## Both Daemons

Use this when tests need the inner daemon and tools also need to inspect host containers. `docker` keeps using the inner daemon, and a separate `docker-host` command uses the host daemon.

This setup needs `socat` and passwordless `sudo` in the image. Images based on `mcr.microsoft.com/devcontainers/base` include `sudo`. Install `socat` in the `Dockerfile`.

Mount the host socket at a path that the inner daemon does not use:

```json
{
  "features": {
    "ghcr.io/devcontainers/features/docker-in-docker:4": {}
  },
  "mounts": [
    "source=/var/run/docker.sock,target=/var/run/docker-host-raw.sock,type=bind"
  ]
}
```

Create a Docker context and the `docker-host` command in `post-create.sh`:

```sh
if ! docker context inspect host >/dev/null 2>&1; then
  docker context create host --docker "host=unix:///var/run/docker-host.sock"
fi

sudo tee /usr/local/bin/docker-host >/dev/null <<'SCRIPT'
#!/bin/sh
exec docker --context host "$@"
SCRIPT
sudo chmod 755 /usr/local/bin/docker-host
```

The mounted socket usually belongs to `root`. Start a proxy that the devcontainer user can access in `post-start.sh`:

```sh
raw_socket=/var/run/docker-host-raw.sock
proxy_socket=/var/run/docker-host.sock

if [ -S "$raw_socket" ] && ! docker-host version >/dev/null 2>&1; then
  sudo rm -f "$proxy_socket"
  sudo sh -c "nohup socat \
    UNIX-LISTEN:${proxy_socket},fork,mode=660,user=$(id -un),group=$(id -gn) \
    UNIX-CONNECT:${raw_socket} >/tmp/docker-host-socat.log 2>&1 &"
fi
```

Rebuild the devcontainer, then check both daemons:

```sh
docker ps
docker-host ps
```

Do not switch the default context to `host`. Tests would then start their containers on the host. Tell AI agents about both commands in the project's agent instructions, because an empty `docker ps` does not mean that the host containers are stopped.

## Security Warning

Host Docker access can be a security issue.

Any process inside the devcontainer that can use the host socket can control Docker on the host machine. That includes an AI agent running commands in the devcontainer.

With host socket access, a tool may be able to:

- start and stop host Docker containers
- build and run images
- mount host paths into containers
- read files made available through Docker mounts
- modify local Docker volumes and networks

The inner daemon does not expose the host socket, but the Docker-in-Docker Feature runs the devcontainer in privileged mode. Privileged mode weakens the isolation between the container and the host.

Use either setup only when the workflow needs it, and monitor AI-driven Docker commands closely.
