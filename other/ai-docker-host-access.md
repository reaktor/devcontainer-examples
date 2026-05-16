# AI Access To Host Docker

Some teams prefer to run their applications in separate containers instead of running the application directly inside the devcontainer. This can also match their local testing workflow when the team publishes Docker images as a build result.

If you want tools inside the devcontainer, including an AI coding agent, to interact with Docker on the host machine, you can bind mount the host Docker socket into the devcontainer.

This enables the AI to read the logs from other Docker applications too, which can be useful when debugging issues or verifying functionalities.

## Mount The Docker Socket

Add this to `.devcontainer/devcontainer.json`:

```json
{
  "mounts": [
    "source=/var/run/docker.sock,target=/var/run/docker.sock,type=bind"
  ]
}
```

Then rebuild the devcontainer.

## Docker CLI Requirement

Mounting the socket gives the container access to the host Docker daemon, but the container still needs a Docker CLI.

If `docker --version` does not work inside the devcontainer, install the Docker CLI in the image or add a devcontainer feature that provides Docker client tooling.

## Security Warning

This can be a security issue.

Any process inside the devcontainer that can use the Docker socket can control Docker on the host machine. That includes an AI agent running commands in the devcontainer.

With Docker socket access, a tool may be able to:

- start and stop host Docker containers
- build and run images
- mount host paths into containers
- read files made available through Docker mounts
- modify local Docker volumes and networks

Use this setup only when the workflow needs it, and monitor AI-driven Docker commands closely.

Do not add Docker socket access to shared examples by default unless the example is specifically about Docker workflows.
