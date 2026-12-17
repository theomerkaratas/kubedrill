# Add HTTPS to an existing Gateway

Gateway `public-gateway` in Namespace `g-edge` only speaks HTTP. Change it so that it also handles **HTTPS on port 443** for the host `kubedrill.localhost`, terminating TLS with the certificate in Secret `kubedrill-tls`.

The listener name is up to you. You may keep or replace the HTTP listener. (No controller runs, the object is checked.)

<details>
<summary>Hint</summary>

`kubectl -n g-edge edit gateway public-gateway`. A listener needs `protocol`, `port`, `hostname` and `tls.certificateRefs`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n g-edge patch gateways.gateway.networking.k8s.io public-gateway --type=json -p '[{"op":"add","path":"/spec/listeners/-","value":{"name":"https","port":443,"protocol":"HTTPS","hostname":"kubedrill.localhost","tls":{"mode":"Terminate","certificateRefs":[{"kind":"Secret","name":"kubedrill-tls"}]}}}]'
```

</details>
