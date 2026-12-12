
# Runtime Secrets

Open WebUI requires a persistent secret key to sign authentication
tokens and protect session-related data.

## Kubernetes Secret

The deployment will reference a Kubernetes Secret named:

`open-webui-secrets`

It will contain this key:

`WEBUI_SECRET_KEY`

The value must be a securely generated random secret.

## Runtime configuration

The container will receive the key through a read-only Kubernetes
Secret volume mounted at:

`/run/secrets/webui_secret_key`

The environment variable will point Open WebUI to that file:

`WEBUI_SECRET_KEY_FILE=/run/secrets/webui_secret_key`

The secret file must be readable by the non-root application user
(UID 1000).

## Important security rules

- Never commit secret values to Git.
- Never put secret values in Docker build arguments or image layers.
- Never include secret values in logs or screenshots.
- Create the Kubernetes Secret outside GitOps, using a secure
  administrative process.
- Keep the same secret across pod restarts and upgrades.

## Deployment status

The Kubernetes Secret has not yet been created.
It will be configured during the deployment phase.
