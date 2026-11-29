# Sealed secrets

Place generated Storm `SealedSecret` resources in this directory. Authentik
secrets belong under `clusters/local/authentik/secrets/`.

- `auth-usvc-secrets`: `OIDC_CLIENT_ID`, `OIDC_CLIENT_SECRET`, `SESSION_SECRET`,
  `INTERNAL_GATEWAY_SECRET`
- `ghcr-pull`: private GHCR image pull credentials

Generate them using the commands in the repository README.

