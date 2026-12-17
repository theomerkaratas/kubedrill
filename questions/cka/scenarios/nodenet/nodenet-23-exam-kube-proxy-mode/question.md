# kube-proxy mode

Write the mode kube-proxy runs in (for example `iptables`, `ipvs` or `nftables`) to `/course/nodenet-23/mode`.

<details>
<summary>Hint</summary>

kube-proxy's configuration is in a ConfigMap. Its logs say it too.

</details>

<details>
<summary>Show solution</summary>

```bash
m=$(kubectl -n kube-system get cm kube-proxy -o jsonpath='{.data.config\.conf}' | awk '/^mode:/{gsub(/"/,"",$2); print $2}')
echo ${m:-iptables} > /course/nodenet-23/mode
```

</details>
