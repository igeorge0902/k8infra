# Railway Apache reverse proxy

This service is the public HTTP entry point for the Cinemas Quarkus services.
It uses the official `httpd:2.4-alpine` image and Railway private networking.

## Routes

| Public path | Private upstream |
| --- | --- |
| `/login/*` | `dalogin.railway.internal:8080` |
| `/mbook-1/*` | `mbook.railway.internal:8888` |
| `/mbooks-1/*` | `mbooks.railway.internal:8080` |

WebSocket routes are declared before their corresponding HTTP routes. The Quarkus
root-path prefixes are preserved; Apache does not rewrite them.

## Railway service configuration

- Repository: `igeorge0902/k8infra`
- Branch: `master`
- Root directory: `/railway/apache-proxy`
- Builder: Dockerfile
- Dockerfile path: `Dockerfile`
- Public container port: `8080`
- `PORT=8080`

The entrypoint changes Apache's listener from port 80 to Railway's `PORT`.
The backend service private-network endpoints must be named `dalogin`, `mbook`,
and `mbooks`, respectively.

CORS is intentionally not hard-coded here: configure an explicit allowed origin
after deciding which Railway domain will be the public gateway. Same-origin web
requests and native iOS requests do not need a wildcard CORS policy.
