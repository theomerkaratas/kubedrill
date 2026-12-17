Credentials for a private registry live in a Secret of a special type, and the Pod names it:

```text
kubectl create secret docker-registry regcred --docker-server=... --docker-username=... --docker-password=...

spec:
  imagePullSecrets:
  - name: regcred
```
