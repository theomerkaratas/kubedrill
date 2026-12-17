# How does a stranger find the cluster?

Be the stranger.

1. Fetch the ConfigMap **without any credentials**:
   `curl -k https://127.0.0.1:6443/api/v1/namespaces/kube-public/configmaps/cluster-info`
2. Now try the same for Namespace `kube-system`, ConfigMap `kubeadm-config`. Write the HTTP status code you get into `/course/ka17/code.txt`
3. From the public ConfigMap, write the `server:` URL into `/course/ka17/server.txt`

<details>
<summary>Hint 1</summary>

`curl -ks -o /dev/null -w '%{http_code}' <url>` prints only the status code.

</details>

<details>
<summary>Hint 2</summary>

The server URL is inside `data.kubeconfig`, on the line starting with `server:`.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -ks https://127.0.0.1:6443/api/v1/namespaces/kube-public/configmaps/cluster-info

curl -ks -o /dev/null -w '%{http_code}' https://127.0.0.1:6443/api/v1/namespaces/kube-system/configmaps/kubeadm-config > /course/ka17/code.txt
kubectl -n kube-public get cm cluster-info -o jsonpath='{.data.kubeconfig}' | awk '$1=="server:" {print $2}' > /course/ka17/server.txt
```

The first request works and the second is `403`: anonymous users may read exactly this one object and nothing else. It contains nothing secret, only where the cluster is and which CA to expect.

</details>
