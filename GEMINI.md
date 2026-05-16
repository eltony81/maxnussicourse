# Project Instructions

This workspace contains a video courses platform built with the Lucky framework (Crystal).

## Workspace Structure

- `max_nussi_video_courses/`: The main Lucky application.
- `docker/`: Docker development configuration (entrypoints, etc).
- `docker-compose.yml`: Local development environment setup.
- `Dockerfile`: Production build configuration.
- `fly.toml`: Fly.io deployment configuration.

## Development & Deployment

- **Docker:** Run `docker compose up` from the root directory to start the development environment.
- **Fly.io:** Run `fly deploy` from the root directory to deploy the application.
- **Lucky CLI:** For development tasks, use `lucky` within the `max_nussi_video_courses/` directory or via `docker compose exec lucky lucky ...`.

## Development Workflows

- **Proactive Monitoring:** After applying any code changes that trigger a recompile (especially Crystal files), the agent MUST monitor the container logs (e.g., `podman logs maxnusprj_lucky_1`) to verify the application starts successfully. If a compilation error or runtime crash is detected, the agent should attempt to fix it immediately without waiting for user input.

## General Conventions

- Follow Crystal and Lucky framework best practices.
- Use `lucky` CLI for development tasks (e.g., `lucky dev`, `lucky db.migrate`).
- Ensure all new features have corresponding tests in the `spec/` directory of the subproject.
