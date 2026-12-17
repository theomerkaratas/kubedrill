# So close

Deployment `gateway` in Namespace `ts-pay` does not start. The Secret it uses, `gateway-creds`, was provided by the security team and **must not be changed**.

Get the Deployment running.

<details>
<summary>Hint 1</summary>

The Events of the Pod name the exact key which could not be found.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n ts-pay describe secret gateway-creds` shows the keys without revealing the values.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-pay describe pods | grep -A6 Events
kubectl -n ts-pay describe secret gateway-creds

kubectl -n ts-pay patch deployment gateway --type=json -p '[{"op":"replace","path":"/spec/template/spec/containers/0/env/0/valueFrom/secretKeyRef/key","value":"api-key"}]'
kubectl -n ts-pay rollout status deployment/gateway --timeout=150s
```

The same error appears for a missing ConfigMap key. Marking a reference `optional: true` would hide it, and start the app without its value.

</details>
