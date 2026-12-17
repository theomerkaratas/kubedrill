With openssl, giving somebody access is key + CSR + sign + assemble a kubeconfig. kubeadm does all four:

```text
kubeadm kubeconfig user --client-name lena --org auditors --config cfg.yaml
                        └ becomes CN = user  └ becomes O = group
```

It prints the kubeconfig to stdout, so you redirect it into a file.
