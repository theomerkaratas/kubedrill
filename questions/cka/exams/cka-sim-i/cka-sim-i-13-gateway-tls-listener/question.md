# Serve a Gateway over TLS

Gateway `club-gateway` in Namespace `i-club` uses GatewayClass `traefik` and only has an HTTP listener. Modify it to handle **HTTPS on port 443** for `club.kubedrill.localhost`, using the TLS certificate in Secret `club-tls`. Keep the GatewayClass.

No Gateway controller runs in this lab, the object is checked.

<details>
<summary>Hint</summary>

Add a listener with `protocol: HTTPS`, `hostname` and `tls.certificateRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-club patch gateways.gateway.networking.k8s.io club-gateway --type=json -p '[{"op":"add","path":"/spec/listeners/-","value":{"name":"https","port":443,"protocol":"HTTPS","hostname":"club.kubedrill.localhost","tls":{"mode":"Terminate","certificateRefs":[{"kind":"Secret","name":"club-tls"}]}}}]'
```

</details>
