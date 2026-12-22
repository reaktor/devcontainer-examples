# SSH, Git, And GitHub

Devcontainers can use SSH keys from the host machine without copying private keys into the container.

Load the key into the host SSH agent. Editors such as VS Code then forward that agent into the devcontainer, so `devcontainer.json` usually needs no SSH settings.

## One-Time Host Setup

Confirm the SSH key exists:

```sh
ls -la ~/.ssh
```

If needed, create a key:

```sh
ssh-keygen -t ed25519 -C "your.email@example.com"
```

Add the public key to GitHub:

```sh
cat ~/.ssh/id_ed25519.pub
```

Copy the output into GitHub under **Settings > SSH and GPG keys**.

Load the key into the macOS agent and store it in the keychain:

```sh
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
```

Confirm the agent has an identity loaded:

```sh
ssh-add -l
```

Confirm GitHub accepts the key from the host machine:

```sh
ssh -T git@github.com
```

GitHub does not provide shell access, so a successful response still says that shell access is not provided.

## Check Agent Forwarding First

Open the devcontainer in the editor and run this in its integrated terminal:

```sh
ssh-add -l
```

If it lists your key, skip the next section.

## Mount The SSH Agent If It Is Not Forwarded

Some clients do not forward the agent. With Docker Desktop on macOS, add the host SSH agent socket mount to `devcontainer.json`:

```json
{
  "mounts": [
    "source=/run/host-services/ssh-auth.sock,target=/ssh-agent,type=bind"
  ],
  "remoteEnv": {
    "SSH_AUTH_SOCK": "/ssh-agent"
  }
}
```

Do not add this when the editor already forwards the agent, because the fixed `SSH_AUTH_SOCK` value can override the forwarded one.

Rebuild the devcontainer after changing `mounts` or `remoteEnv`.

## Check Inside The Devcontainer

Inside the devcontainer, check that the socket path is configured:

```sh
echo "$SSH_AUTH_SOCK"
test -S "$SSH_AUTH_SOCK" && echo "SSH agent socket is available"
```

Confirm the forwarded agent exposes an identity:

```sh
ssh-add -l
```

Confirm GitHub access:

```sh
ssh -T git@github.com
```

If `ssh` or `ssh-add` is missing, install OpenSSH client tools in the image or add a devcontainer feature that provides them.

## Git Remote URLs

SSH authentication is used when the Git remote uses an SSH URL:

```sh
git remote -v
```

Expected shape:

```text
git@github.com:owner/repository.git
```

If the remote uses HTTPS and you want SSH, change it:

```sh
git remote set-url origin git@github.com:owner/repository.git
```

## Git Identity

Git commits still need a user name and email inside the container:

```sh
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

For project-specific identity, omit `--global` and run the commands in the repository.

## Common Fixes

If `ssh-add -l` says no identities are loaded, load the key on the host machine and reopen the devcontainer.

If you mounted the socket and it does not exist inside the container, check that the mount path is supported by the host devcontainer tool and rebuild the container.

If GitHub rejects the key, confirm the public key is added to the correct GitHub account or organization.

Do not copy private keys into the repository or commit `.ssh` directories.
