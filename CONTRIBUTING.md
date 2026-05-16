# Contributing

This repository contains small, practical devcontainer examples. Each example should be easy to inspect, copy, and adapt. Please, feel free to contribute changes to expand the project or correct any mistakes or issues in it.

## Adding An Example

Create one folder per example at the repository root. Use a clear folder name that describes the stack or purpose, such as `python-fastapi-postgres` or `node-react-postgres-ai`.

An example folder should include:

- `devcontainer.json`
- `README.md`
- `Dockerfile`, `docker-compose.yml`, or scripts when the example needs them

Keep examples focused. Include the tools needed for the intended stack, but avoid project-specific secrets, private registry references, personal paths, and organization-only assumptions.

## Documentation

Update `CONTENTS.md` when adding an example. It should list the example and describe its purpose in one short sentence.

Each example should have its own README that explains:

- what the example is for
- what tools and services are included
- how to copy it into a target repository
- any credentials, ports, volumes, or lifecycle scripts used for local development

Use `other/` for focused know-how files that explain how to get a specific task working without adding a complete devcontainer example. Update `other/README.md` when adding a new know-how file.

## Validation

Before opening a pull request, run checks that match the changed files. Useful checks include:

- `jq empty <example>/devcontainer.json`
- `bash -n <example>/scripts/*.sh`
- `docker compose -f <example>/docker-compose.yml config`
- `docker build -t <temporary-image-name> <example>`
- a short smoke test that confirms expected tools and services start

If a check cannot be run locally, mention that in the pull request.

## Style

Prefer deterministic, low-risk examples. Keep paths simple after copying files into `.devcontainer/` in another repository.

Do not store secrets in devcontainer files. Use placeholder local development credentials only when the example intentionally includes a local service such as PostgreSQL.

# Example Ideas for you to expand this repo

These are candidate examples that could expand the repository later. Keep the names stable if one of these ideas is promoted into a real example folder.

- `browser-testing-playwright`: Node.js and Playwright browsers for reproducible frontend and end-to-end test environments.
- `data-science-python`: Python with Jupyter, pandas, Polars, scikit-learn, and optional PostgreSQL client tooling.
- `go-postgres-redis`: Go API development with PostgreSQL, Redis, Air hot reload, and golangci-lint.
- `java-spring-postgres`: Java LTS with Spring Boot, Maven or Gradle, and PostgreSQL.
- `ml-python-gpu`: Python ML setup with CUDA-capable variant notes, PyTorch or TensorFlow guidance, and a CPU fallback.
- `mobile-flutter-android-lite`: Flutter SDK with Android command-line tools for a lighter mobile development setup.
- `node-nest-postgres-rabbitmq`: NestJS backend with PostgreSQL and RabbitMQ for service or event-driven projects.
- `observability-stack`: OpenTelemetry Collector, Prometheus, Grafana, and log or trace tooling for local service observability.
- `polyglot-monorepo`: Multi-stack repository example with Node plus .NET or Python, PostgreSQL, Redis, shared scripts, and clear workspace conventions.
- `python-django-postgres-redis`: Django with PostgreSQL, Redis cache or session service, and Celery-ready structure.
- `rust-postgres`: Rust backend with PostgreSQL, cargo tools, sqlx CLI, rustfmt, and clippy.
- `terraform-localstack-aws`: Terraform, AWS CLI, and LocalStack for local AWS-style infrastructure development.
