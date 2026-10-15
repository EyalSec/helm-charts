# EyalSec Helm charts

Helm charts for running your services with EyalSec.

```bash
helm repo add eyalsec https://eyalsec.github.io/helm-charts
helm repo update
helm search repo eyalsec
```

| Chart | What it does |
|---|---|
| [es-python](charts/es-python/README.md) | Runs a Python service under es-python, the EyalSec Python runtime. Each pod installs es-python when it starts and reports to your EyalSec dashboard as its own machine. |

es-python follows untrusted input to the SQL query, shell command or file path
that uses it, and reports each flow or stops it, as you choose. It needs an
EyalSec account: [book a live demo](https://eyalsec.com/contact), and see
[eyalsec.com/pricing](https://eyalsec.com/pricing).

Charts are released from `main` by
[chart-releaser](https://github.com/helm/chart-releaser-action): a version bump
in a chart's `Chart.yaml` publishes it as a GitHub release and adds it to the
repository index on the `gh-pages` branch.

MIT licensed. See [LICENSE](LICENSE).
