# Lifecycle Script Logs

Devcontainer lifecycle commands can fail before the editor UI makes the problem obvious. Logs from `postCreateCommand`, `postStartCommand`, or related scripts are useful because the command output is not always easy to find after a rebuild or reopen.

One practical pattern is to have each lifecycle script write to a log file inside `.devcontainer/`.

## Basic Pattern

At the top of a script, choose a log path and redirect output through `tee`:

```sh
#!/usr/bin/env bash
set -euo pipefail

log="/workspace/.devcontainer/post-create.log"
exec > >(tee -a "$log") 2>&1

echo "[post-create] start"

# setup commands here

echo "[post-create] done"
```

For a post-start script, use a separate file:

```sh
log="/workspace/.devcontainer/post-start.log"
exec > >(tee -a "$log") 2>&1
```

Using `tee -a` keeps output visible in the command stream while also appending it to the log file.

## Why This Helps

Lifecycle logs make it easier to debug:

- dependency install failures
- missing files or wrong workspace paths
- permission problems
- service readiness checks
- commands that work in a terminal but fail during container startup

When a devcontainer rebuild fails or behaves strangely, open the log files in `.devcontainer/` before changing the setup.

## What To Log

Keep logs useful but not noisy:

- print a clear start and done marker
- print tool versions when they matter
- let failing commands write their own error output
- include enough context to identify which step failed

Avoid logging secrets, tokens, private environment variable values, or full `.env` contents.

## Keep Optional Steps From Stopping Startup

With `set -e`, one failing command ends the script. If `postCreateCommand` fails, `postStartCommand` does not run either, so an optional step can leave the container half configured.

Let optional steps print a warning instead:

```sh
if ! pre-commit install; then
  echo "[post-create] WARNING: pre-commit install failed, hooks are not installed" >&2
fi
```

Keep required steps, such as dependency installs, as hard failures.

## Git Ignore Note

If logs are written into `.devcontainer/`, add them to the target project's `.gitignore`:

```gitignore
.devcontainer/*.log
```

The logs are local debugging artifacts. They should not usually be committed.
