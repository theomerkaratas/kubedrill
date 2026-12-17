# How are Services implemented here?

Write the **mode** that kube-proxy is configured with in this cluster into `/course/nn09/mode.txt`.

<details>
<summary>Hint 1</summary>

Look for `mode:` in the ConfigMap. kube-proxy also logs it at startup.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n kube-system get configmap kube-proxy -o yaml | awk '$1=="mode:"{print $2; exit}' > /course/nn09/mode.txt
```

Knowing the mode tells you where to look when a Service IP does not answer: iptables rules, or `ipvsadm`.

</details>
