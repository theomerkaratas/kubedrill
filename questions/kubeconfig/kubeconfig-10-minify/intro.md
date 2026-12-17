You do not give a colleague your whole kubeconfig:

```text
kubectl config view --minify --flatten --context=<name>
         └ only that context   └ certificates included
```
