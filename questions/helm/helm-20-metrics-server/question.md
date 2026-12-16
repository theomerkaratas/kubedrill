# Install metrics-server

`kubectl top` does not work, because the cluster has no metrics-server. The Helm repository `metrics-server` is already configured.

1. Install chart `metrics-server/metrics-server` version `3.12.2` as Release `metrics-server` in Namespace `kube-system`
2. The kubelets in this cluster use self-signed certificates, so metrics-server must run with the argument `--kubelet-insecure-tls`
3. Make sure that `kubectl top nodes` shows values. It can take a minute after the Pod is ready

<details>
<summary>Hint 1</summary>

The chart has a value for extra command line arguments. Look for it in the default values.

</details>

<details>
<summary>Hint 2</summary>

`--set` writes a list with curly braces: `--set 'args={--some-flag}'`

</details>

<details>
<summary>Show solution</summary>

```bash
# Which value holds extra arguments?
helm show values metrics-server/metrics-server --version 3.12.2 | grep -B2 -A8 '^args:'

helm install metrics-server metrics-server/metrics-server --version 3.12.2 \
  -n kube-system --set 'args={--kubelet-insecure-tls}' --wait --timeout 180s

for i in $(seq 12); do kubectl top nodes && break; sleep 10; done
```

`{a,b}` is how `--set` writes a list. Without the flag the Pod never becomes ready, and its logs show `x509: cannot validate certificate`.

</details>
