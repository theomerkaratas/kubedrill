# A Service for two Pods, and a list of IPs

In Namespace `j-prism`:

1. Create ClusterIP Service `unit-svc` which exposes **only** the Pods `unit-31` and `unit-33`, with port `8080` and targetPort `80`
2. Write the names and IP addresses of **all** Pods in the Namespace to `/course/sim-j/3/pod-ips`, sorted by IP, with the header line `POD_NAME IP_ADDR` (columns separated by spaces or tabs)

<details>
<summary>Hint</summary>

Compare the labels with `--show-labels` to find a selector. `kubectl get pods -o custom-columns=POD_NAME:...,IP_ADDR:... --sort-by=...` prints the header for you.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n j-prism"
$n create service clusterip unit-svc --tcp=8080:80
$n set selector service unit-svc tier=edge
$n get pods -o custom-columns=POD_NAME:.metadata.name,IP_ADDR:.status.podIP --sort-by=.status.podIP > /course/sim-j/3/pod-ips
```

</details>
