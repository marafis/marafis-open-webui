
# Marafis Open WebUI

A Marafis-maintained container image based on the official
[Open WebUI](https://github.com/open-webui/open-webui) slim image.

## Purpose

This repository builds a Marafis-maintained, non-root variant of Open WebUI.
The non-root runtime configuration is being evaluated and tested for the
Marafis AI learning environment.

Open WebUI provides a browser-based interface for interacting with locally
hosted language models, including models served by Ollama.

## Base image

- Upstream project: Open WebUI
- Upstream version: `0.14.0`
- Base image: `ghcr.io/open-webui/open-webui:v0.14.0-slim`
- Runtime user: UID `1000`, GID `1000`
- Target platform: `linux/amd64`

This repository does not fork or rebuild the Open WebUI application source.
It customizes the upstream container image for Marafis deployment.

## Build and publishing

GitHub Actions handles image builds:

| Event | Behaviour |
|---|---|
| Pull request | Build and validate; do not publish |
| Push to `main` | Build and publish to GHCR |

Published image references:

- Immutable: `ghcr.io/marafis/marafis-open-webui:sha-<commit>`
- Convenience tag: `ghcr.io/marafis/marafis-open-webui:edge`

Use the immutable SHA tag for Kubernetes deployments.

## Security

- The application runs as a non-root user.
- Runtime credentials must not be stored in this repository.
- The Open WebUI secret key is supplied at runtime through a Kubernetes Secret.
- Pull-request builds do not receive package-write permissions.
- Publishing an image does not deploy it to Kubernetes.

See [docs/SECRETS.md](docs/SECRETS.md) for the runtime secret requirements.

## Deployment

Kubernetes manifests are maintained separately in:

[marafis-infra](https://github.com/marafis/marafis-infra)

Deployment is managed through Argo CD and the Marafis GitOps workflow.
This repository does not automatically modify infrastructure manifests.

## Upstream project

[Open WebUI](https://github.com/open-webui/open-webui)
