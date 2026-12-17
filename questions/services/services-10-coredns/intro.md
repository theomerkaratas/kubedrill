CoreDNS is an ordinary Deployment in `kube-system`, and its configuration is an ordinary ConfigMap, holding a file called `Corefile`:

```text
.:53 {
    kubernetes <cluster domain> ...   answers for Services
    forward . /etc/resolv.conf        everything else goes here
    cache 30
}
```
