# Local backend launcher

`local/dev-backends.sh` runs the Quarkus backends with `./mvnw quarkus:dev` on the ports that the
local Apache (`/opt/homebrew/etc/httpd/httpd.conf`) proxies to. It does not change Apache.

The launcher resolves its own directory and uses `k8infra/local/../..` as the Cinemas checkout
root, independently of your current working directory. Examples below use `k8infra/local/`:

```bash
./dev-backends.sh                 # all four modules
./dev-backends.sh dalogin mbook   # selected modules (aliases: login, simple, full dir names)
./dev-backends.sh --help
```

From the Cinemas checkout root, use `./k8infra/local/dev-backends.sh`; from `k8infra/`, use
`./local/dev-backends.sh`. From any other directory, use the absolute path to the script.
The same module arguments and `--help` work with each invocation.

| Module | Apache path | HTTP port | Debug port |
|---|---|---|---|
| `dalogin-quarkus` (`dalogin`, `login`) | `/login` | 8181 | 5005 |
| `mbook-quarkus` (`mbook`) | `/mbook-1` (+ WebSocket) | 8888 | 5006 |
| `mbooks-quarkus` (`mbooks`) | `/mbooks-1` (+ WebSocket) | 9000 | 5007 |
| `simple-service-webapp-quarkus` (`simple`) | `/simple-service-webapp` | 8085 | 5008 |

The script runs in the foreground. Press Ctrl+C to stop every process group it started. If any
module exits, the script prints the last lines of that module's log and stops the others. Before
starting anything, it fails if a selected HTTP or debug port already has a listener. It never
stops existing processes.

## Environment

| Variable | Default | Purpose |
|---|---|---|
| `WILDFLY_URL` | `http://localhost` | Base URL dalogin uses for `/mbook-1` and `/mbooks-1` (through Apache on port 80). An existing value is kept. |
| `CINEMAS_DEBUG` | `true` | Use `false` to turn off JDWP. |
| `CINEMAS_MAVEN_SETTINGS` | unset | For example, `k8infra/settings-local.xml`, passed as `-s`. A relative path is resolved from the repository root. |
| `CINEMAS_MVN_ARGS` | unset | Extra Maven arguments, such as `-o`. |
| `CINEMAS_LOG_DIR` | `<repo>/.dev-logs` | Location of the per-module `<module>.log` files. They are truncated on each start. |
| `CINEMAS_FOLLOW_LOGS` | `1` | Use `0` to write logs only to files instead of streaming prefixed output. |
| `CINEMAS_STOP_GRACE` | `20` | Seconds between `TERM` and `KILL` when stopping. |

Maven always runs in batch mode, with the Quarkus dev console and continuous testing disabled.

## Prerequisites

Start these yourself; the script does not start them:

- **MySQL** on `localhost:3306`. Credentials come from each module's `application.properties` or
  from `DB_URL` / `DB_URL_BOOKS` / `QUARKUS_DATASOURCE_*`. The script does not load
  `dalogin-quarkus/.env.local`. To use it, export its values first.
- **Kafka** for mbook and mbooks, at `BOOTSTRAP_URL` (default `localhost:9092`).
- **OTLP collectors**, if you want telemetry: port 4318 (`http/protobuf`) for dalogin and
  simple-service-webapp, and port 4317 (`grpc`) for mbook and mbooks. Telemetry settings are left
  as they are.

## Limitations

- The port check runs once before startup, so another process can still take a port in between.
- If `lsof` is missing, the port check is skipped with a warning.
- If the terminal has `stty tostop` set, the background log followers may stop. Use
  `CINEMAS_FOLLOW_LOGS=0` and `tail -f ../../.dev-logs/*.log` from `k8infra/local/` instead
  (or use the absolute path to the checkout's `.dev-logs/` directory).
- `kill -9` on the script skips cleanup. In that case, stop the remaining processes by the
  process-group IDs printed at startup.
- If you start the script as a background job from a non-interactive shell (no job control),
  SIGINT is ignored. Stop it with `kill -TERM <pid>` instead.
