# Project Storm GitOps

Argo CD manifests for the local k3d deployment of Project Storm.

## Repository layout

```text
argocd/apps/                Argo CD Application definitions
charts/efg-storm/           Project Storm Helm chart
charts/authentik/            Authentik Helm chart
efg-storm/local/             Project Storm environment values
authentik/local/              Authentik environment values
clusters/local/secrets/      Local Storm sealed secrets
clusters/local/authentik/secrets/ Authentik sealed secrets
```

## Prerequisites

- k3d with an ingress controller exposing ports 80 and 443
- `kubectl`
- Argo CD installed in the `argocd` namespace
- Sealed Secrets controller installed
- Images published to GHCR:
  - `ghcr.io/jackdaviscloud/efg-storm-fe`
  - `ghcr.io/jackdaviscloud/efg-storm-auth-usvc`
  - `ghcr.io/jackdaviscloud/efg-storm-gateway`

The GitHub Container Registry packages must be public, or the cluster must have an
image pull secret.

## Bootstrap Argo CD

```bash
kubectl apply \
  -f argocd/apps/efg-storm-local.yaml \
  -f argocd/apps/efg-storm-authentik-local.yaml
```

Argo CD renders separate `charts/efg-storm` and `charts/authentik` charts with
environment-specific values. The Storm and Authentik workloads are separate
Argo CD applications and separate Helm releases.

## Create sealed secrets

Create the source secrets locally, then seal them before committing. Do not commit
the source YAML files.

```bash
kubectl -n storm create secret generic authentik-secrets \
  --from-literal=AUTHENTIK_SECRET_KEY="$(openssl rand -hex 32)" \
  --dry-run=client -o yaml | kubeseal --format yaml > /tmp/authentik-secrets.yaml

kubectl -n storm create secret generic authentik-db \
  --from-literal=POSTGRES_PASSWORD="$(openssl rand -base64 32)" \
  --dry-run=client -o yaml | kubeseal --format yaml > /tmp/authentik-db.yaml

kubectl -n storm create secret generic auth-usvc-secrets \
  --from-literal=OIDC_CLIENT_ID='replace-me' \
  --from-literal=OIDC_CLIENT_SECRET='replace-me' \
  --from-literal=SESSION_SECRET="$(openssl rand -base64 48)" \
  --from-literal=INTERNAL_GATEWAY_SECRET="$(openssl rand -base64 48)" \
  --dry-run=client -o yaml | kubeseal --format yaml > /tmp/auth-usvc-secrets.yaml
```

Commit the resulting `SealedSecret` resources under the paths used by their
application:

- Authentik secrets: `clusters/local/authentik/secrets/`
- Storm/auth service secrets: `clusters/local/secrets/`
The Authentik client must use:

```text
http://storm.localhost/api/v1/auth/callback
```

The Authentik issuer used by the auth service is:

```text
http://authentik.localhost/application/o/storm-development/
```

The local overlay uses `offline_access` so access tokens can be refreshed without
requiring the user to log in every few minutes.

