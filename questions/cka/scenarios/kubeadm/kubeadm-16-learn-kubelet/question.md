# The one thing that is not a Pod

1. Run `systemctl status kubelet`, and find the path of its config file in the command line
2. In that config file, find the setting which tells the kubelet **which directory to watch for static Pods**. Write the directory into `/course/ka16/static-path.txt`
3. In the same file, find the IP address that every Pod is given as its **DNS server**. Write it into `/course/ka16/dns.txt`

<details>
<summary>Hint 1</summary>

The config file is `/var/lib/kubelet/config.yaml`.

</details>

<details>
<summary>Hint 2</summary>

Look for `staticPodPath` and `clusterDNS`.

</details>

<details>
<summary>Show solution</summary>

```bash
systemctl status kubelet --no-pager || true
grep -E -A1 'staticPodPath|clusterDNS' /var/lib/kubelet/config.yaml

echo /etc/kubernetes/manifests > /course/ka16/static-path.txt
grep -A1 '^clusterDNS:' /var/lib/kubelet/config.yaml | tail -1 | tr -d '" -' > /course/ka16/dns.txt
```

`staticPodPath` is the whole secret behind the manifests folder. And `clusterDNS` is the ClusterIP of the `kube-dns` Service, which you can confirm with `kubectl -n kube-system get svc kube-dns`.

</details>
