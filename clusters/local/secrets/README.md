# Sealed secrets

Place generated `SealedSecret` resources in this directory. The following secret
names are required:

- `authentik-secrets`: `AUTHENTIK_SECRET_KEY`
- `authentik-db`: `POSTGRES_PASSWORD`
- `auth-usvc-secrets`: `OIDC_CLIENT_ID`, `OIDC_CLIENT_SECRET`, `SESSION_SECRET`,
  `INTERNAL_GATEWAY_SECRET`

Generate them using the commands in the repository README. This file is excluded
from the Kustomize resource list because Markdown is not a Kubernetes manifest.

