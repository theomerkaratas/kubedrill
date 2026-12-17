`kubeadm certs` is for certificates of a cluster that **already exists**. The command you will use most:

```text
kubeadm certs check-expiration
```

The report has two tables:

```text
top     the certificates of components   valid 1 year   you renew these
bottom  the CAs                          valid 10 years
```
