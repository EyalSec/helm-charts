# Changelog

## 1.0.0 (2026-10-15)

First release: runs a Python service under es-python as a StatefulSet, with an
init container that installs es-python into each pod and only it holding the
API key.
