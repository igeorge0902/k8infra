# k8infra

Kubernetes manifests, API tests, and deployment runbook for the Cinemas booking platform.

## Contents

| File | Purpose |
|------|---------|
| `k8infra/quarkus-backend.yaml` | **Primary manifest** — deploys all services (dalogin, mbook, mbooks, simple-service-webapp), MySQL, Kafka, ZooKeeper, Apache reverse proxy, and NGINX ingress into the `cinemas` namespace |
| `k8infra/kubernetes.yaml` | Legacy WildFly-era manifest (reference only) |
| `k8infra/README-k8s-local.md` | Step-by-step local deployment runbook (Minikube + Colima/Docker; Podman optional) |
| `k8infra/system-documentation.html` | Comprehensive HTML documentation — architecture diagrams, database schemas, API reference, refactoring suggestions |
| `k8infra/api-smoke-restassured/` | **Primary API smoke framework** — Java + RestAssured tests |
| `k8infra/mysql_8/login.sql`, `k8infra/mysql_8/book.sql` | Canonical full database snapshots |
| `k8infra/mysql_8/backup/` | Backup/archive files; not the canonical seed paths |
| `k8infra/pictures/` | Repository-side image assets copied to the runtime `/pictures` mount |
| `k8infra/gen-quarkus-backend.py` | Utility to regenerate the primary manifest from the legacy manifest |
| `k8infra/railway/apache-proxy/` | Dockerized Apache reverse proxy for Railway private networking |
| `k8infra/settings-local.xml` | Maven settings for local builds |
| `k8infra/tls/` | Self-signed TLS certificate + key for the NGINX ingress |

Contents paths and the command examples below are relative to the Cinemas checkout root
(the directory containing `k8infra/`).

## Quick start

Run these commands from the repository root.

```bash
# Deploy to Minikube
kubectl apply -f k8infra/quarkus-backend.yaml
```

Database seeding is intentionally a separate, explicit step: the canonical snapshots replace
table contents. Follow the [local Kubernetes runbook](README-k8s-local.md#4-seed-databases)
only when that replacement is intended; authenticate without putting credentials in commands
or documentation. The importing account becomes the definer of imported views.

For the full step-by-step guide, see [README-k8s-local.md](README-k8s-local.md).

## Run backends without Kubernetes

From the Cinemas repository root, start the local Quarkus backends with:

```bash
./k8infra/local/dev-backends.sh
```

This launcher does not start MySQL or Kafka, configure Apache, or deploy Kubernetes resources.
It checks selected ports and starts the requested backend processes only. See
[local backend launcher](local/README.md) for prerequisites, ports, and options.

## API smoke tests

The Java + RestAssured tests use system Maven 3 and JDK 21. From the repository root, run the
non-live suite (live endpoint and booking-race tests are disabled):

```bash
(cd k8infra && MAVEN_BASEDIR="$PWD" mvn -s settings-local.xml \
  -f api-smoke-restassured/pom.xml test -DsmokeLive=false)
```

`MAVEN_BASEDIR` prevents the smoke module's `.mvn/maven.config` from selecting a
workstation-specific settings path. The `-s` option uses this repository's Maven settings;
see [the smoke-test README](api-smoke-restassured/README.md) before enabling live tests.

## Kubernetes topology

```
                    ┌─────────────────┐
                    │  NGINX Ingress   │  (TLS termination, milo.crabdance.com)
                    └────────┬────────┘
                             │
                    ┌────────▼────────┐
                    │  Apache Proxy    │  (:80, route-based dispatch)
                    └──┬──┬──┬──┬─────┘
         /login        │  │  │  │  /simple-service-webapp
    ┌────▼────┐  ┌─────▼┐ │  │  └────────▼──────────────┐
    │ dalogin │  │mbook │ │  │     │ simple-service-webapp│
    │ :8080   │  │:8888 │ │  │     │ :8085               │
    └──┬──────┘  └──┬───┘ │  │     └─────────────────────┘
       │            │     │  │ /mbooks-1
       │  ┌─────────┘     │  └──────▼─────┐
       │  │               │   │  mbooks   │
       │  │               │   │  :8080    │
       │  │               │   └─────┬─────┘
       ▼  ▼               │         ▼
    ┌──────────┐     ┌────▼────┐  ┌────────┐
    │ MySQL    │     │  Kafka  │  │ZooKeeper│
    │ :3306    │     │  :9092  │  │ :2181   │
    │login_+book│    └─────────┘  └────────┘
    └──────────┘
```

Apache routes `/login`, `/mbook-1`, `/mbooks-1`, and `/simple-service-webapp` to their
backend services. Keep the `/mbook-1/ws` and `/mbooks-1/ws` WebSocket proxy rules before
their parent HTTP routes; Apache proxy matching is order-sensitive.

## Database notes

- MySQL runs with `--lower-case-table-names=1` for Hibernate entity compatibility.
- `k8infra/mysql_8/login.sql` and `k8infra/mysql_8/book.sql` are the authoritative
  full data snapshots. Importing them overwrites table contents; view definers become
  the account performing the import.
- `k8infra/mysql_8/backup/` holds backup/archive material; use the two canonical files above
  for the documented seed procedure.
- Repository image assets live under `k8infra/pictures/`. Kubernetes mounts the
  `pictures-pvc` at `/pictures`; these are distinct paths. See
  [the runbook's pictures-volume section](README-k8s-local.md#4b-populate-pictures-volume).

## CI tooling (local pre-push)

```bash
# From the k8infra repository root:
python3 ci/check_governance.py
```

This runs naming lint + doc drift checks in one command.

## Part of the Cinemas platform

| Service | Repo | Role |
|---------|------|------|
| dalogin-quarkus | [igeorge0902/dalogin-quarkus](https://github.com/igeorge0902/dalogin-quarkus) | Auth gateway |
| mbook-quarkus | [igeorge0902/mbook-quarkus](https://github.com/igeorge0902/mbook-quarkus) | User/device API |
| mbooks-quarkus | [igeorge0902/mbooks-quarkus](https://github.com/igeorge0902/mbooks-quarkus) | Movie/booking/payment API |
| simple-service-webapp-quarkus | [igeorge0902/simple-service-webapp-quarkus](https://github.com/igeorge0902/simple-service-webapp-quarkus) | Image server |
| **k8infra** | this repo | Kubernetes manifests, SQL fixes, deploy runbook |

