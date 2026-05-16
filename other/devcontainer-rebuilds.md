# Devcontainer Rebuilds

Some changes require a devcontainer rebuild before they take effect. Others only need a terminal restart or editor reload.

## Usually Requires Rebuild

Rebuild after changing:

- `.devcontainer/devcontainer.json`
- `.devcontainer/Dockerfile`
- `.devcontainer/docker-compose.yml`
- files referenced by Docker build steps
- lifecycle commands such as `postCreateCommand`
- files used by lifecycle scripts during container creation

In VS Code, open the command palette and run:

```text
Dev Containers: Rebuild Container
```

## Usually Requires Reopen Or Restart

Restart the terminal or reopen the container after changing:

- shell profile files
- PATH-related environment variables
- editor settings inside `customizations.vscode.settings`
- VS Code extension recommendations

## Usually Does Not Require Rebuild

Application source changes usually do not require a devcontainer rebuild. Use the project's normal development command instead, such as:

```sh
npm run dev
dotnet watch
python manage.py runserver
```

## Team Note

When devcontainer files are committed, every developer using the container should rebuild locally. Containers are local runtime environments, so one developer rebuilding does not update another developer's machine.
