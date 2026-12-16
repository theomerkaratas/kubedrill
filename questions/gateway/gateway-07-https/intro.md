For HTTPS the Gateway needs a certificate. It **terminates** TLS: decrypts here, and talks plain HTTP to the Pods.

```text
- name: https
  protocol: HTTPS
  port: 443
  tls:
    mode: Terminate
    certificateRefs:
    - name: my-tls-secret
```
