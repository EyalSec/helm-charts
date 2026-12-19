# EyalSec Helm charts

Helm charts by EyalSec for running a Python service on Kubernetes under es-python. es-python is runtime application self-protection (RASP) and interactive application security testing (IAST) for Python, made by EyalSec. It runs your Django, Flask or FastAPI application, worker, script or test suite unchanged and reports or blocks SQL injection, command injection, insecure deserialization, path traversal and SSRF at the operation.

```bash
helm repo add eyalsec https://eyalsec.github.io/helm-charts
helm repo update
helm search repo eyalsec
```

| Chart | What it does |
|---|---|
| [es-python](https://github.com/EyalSec/helm-charts/tree/main/charts/es-python) | Runs a Python service under es-python, the EyalSec Python runtime. Each pod installs es-python when it starts and reports to your EyalSec dashboard as its own machine. |

The chart needs an EyalSec account: sign up at [eyalsec.com](https://eyalsec.com) (the first month is free), and see
[eyalsec.com/pricing](https://eyalsec.com/pricing). A worked example with a
service image, values and an Argo CD application is in
[python-web-security-examples/deploy](https://github.com/EyalSec/python-web-security-examples/tree/main/deploy).

Chart source, values and changelog: [github.com/EyalSec/helm-charts](https://github.com/EyalSec/helm-charts). Guides: [detect attacks on Python apps in Kubernetes](https://eyalsec.com/docs/kubernetes-python-attack-detection) and [use es-python in a container](https://eyalsec.com/docs/containers).
