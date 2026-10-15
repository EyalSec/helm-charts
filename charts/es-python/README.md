# es-python Helm chart

**Run a Python service on Kubernetes under es-python, the EyalSec Python runtime. Each pod installs es-python when it starts and reports to your EyalSec dashboard as its own machine.**

Your service already has an image and probably a chart. This chart runs that
same image with one addition: an init container installs es-python into a
volume the pod shares, using your EyalSec API key, and your service then starts
with `es-python` where it started `python`. Your image does not change, and the
API key is visible only to the install step, never to your service.

es-python follows untrusted input to the SQL query, shell command or file path
that uses it. You choose, per machine, whether it reports each flow or also
stops it.

**For:** teams with an EyalSec account that includes es-python, running a
Linux image (x86_64 or aarch64, glibc based) with Python 3.9 to 3.14, `curl`
and `bash`. Kubernetes 1.23 or newer.

## Install

```bash
kubectl create secret generic eyalsec-api-key --from-literal=api-key='es2_...'

helm repo add eyalsec https://eyalsec.github.io/helm-charts
helm install my-service eyalsec/es-python \
  --set image.repository=registry.example.com/my-service \
  --set image.tag=1.4.2 \
  --set 'args={app.py}' \
  --set containerPort=8000 \
  --set eyalsec.existingSecret=eyalsec-api-key \
  --set eyalsec.authorized=true
```

Create the key under **Settings > API access** on your dashboard, with full
access, since installing is a write
([API keys](https://eyalsec.com/docs/api-keys)).

`eyalsec.authorized=true` is your confirmation that you own these workloads or
are authorized to monitor them, that you will not use es-python to surveil
third parties, and that you are not located in or a national of an embargoed
destination and not on a denied-party list: the same statement as the tick box
on the Machines page. es-python may capture values from your program's memory,
including secrets and personal data, when untrusted data reaches a monitored
operation.

## Values

| Key | Default | Meaning |
|---|---|---|
| `image.repository`, `image.tag` | required | Your service's image. It must contain the `python3` your service uses, plus `curl` and `bash`. |
| `args` | `[]` | What you would pass to `python`, for example `["app.py"]` or `["-m", "myapp"]`. |
| `command` | `[]` | Replaces the default command, `<home>/.local/bin/es-python`. |
| `replicaCount` | `1` | Pods. Each pod is one machine. |
| `containerPort` | `null` | Set it to get a ClusterIP Service in front of the pods. |
| `env`, `envFrom`, `resources`, `nodeSelector`, `tolerations`, `affinity` | | As in any chart, for your service's container. |
| `podSecurityContext` | `{}` | Applies to both containers, which must run as the same user. |
| `eyalsec.authorized` | `false` | Must be `true`. |
| `eyalsec.existingSecret` | `""` | A Secret holding the API key (recommended). |
| `eyalsec.existingSecretKey` | `api-key` | The key inside that Secret. |
| `eyalsec.apiKey` | `""` | The API key itself, if you do not use a Secret. Pass it with `--set`, never in a values file you commit. |
| `eyalsec.machinePrefix` | `""` | Machine names are `<prefix><pod name>`; the default prefix is `<namespace>-`. |
| `eyalsec.pythonVersion` | `""` | `3.9` to `3.14`. Empty matches the image's `python3`. |
| `eyalsec.url` | `https://eyalsec.com` | Your EyalSec address. |
| `eyalsec.home` | `/eyalsec` | Where es-python is installed in the pod. |

## How it works

The chart runs your service as a StatefulSet, so each pod has a stable name:
`my-service-es-python-0`, `-1`, and so on. That name is its machine name,
which keeps the number of machines equal to the number of replicas however
often pods restart.

When a pod starts, the `install-es-python` init container finds the pod's
machine on your account (adding it the first time), gets a fresh one-time
install secret, and installs es-python into an `emptyDir` volume. Your service's
container mounts the same volume and starts under es-python. Every pod start
reinstalls, the way a CI job reinstalls its machine on every run: an install
belongs to the pod it ran in.

Follow an install with
`kubectl logs my-service-es-python-0 -c install-es-python`.

## Things to know

- **Each pod is one machine** and counts toward your
  [machine limit](https://eyalsec.com/docs/plans#machine-limit). After scaling
  down, delete the machines of removed pods on the Machines page.
- **Start-up takes longer.** Each pod start downloads and unpacks the runtime
  before your service starts. Size `eyalsec.installResources` and your probes'
  initial delays for that.
- **Same image, same Python.** The install step runs your own image so that
  es-python matches its distribution and Python version, and uses the packages
  you installed into that Python.
- **One user for both containers.** es-python's files belong to the user that
  installed them, so set the user in `podSecurityContext`, not per container.

## Getting es-python

es-python needs an EyalSec account. To get one,
[book a live demo](https://eyalsec.com/contact); pricing is at
[eyalsec.com/pricing](https://eyalsec.com/pricing).

## License

MIT.
