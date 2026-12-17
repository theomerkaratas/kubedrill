# Terminate TLS at the Gateway

Gateway `edge` in `gateway-61` has only an HTTP listener. Add a listener `https` on port `443`, protocol `HTTPS`, terminating TLS with Secret `edge-cert`. Keep the HTTP listener. Only the object is checked.

<details>
<summary>Hint</summary>

A JSON patch can append to a list with the path `/-`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n gateway-61 patch gateways.gateway.networking.k8s.io edge --type=json -p '[{"op":"add","path":"/spec/listeners/-","value":{"name":"https","protocol":"HTTPS","port":443,"tls":{"mode":"Terminate","certificateRefs":[{"name":"edge-cert"}]}}}]'
```

</details>
