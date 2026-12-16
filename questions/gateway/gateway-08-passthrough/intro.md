The opposite of terminating. With **Passthrough**, the Gateway never decrypts; the Pod holds the certificate.

```text
Terminate    client ══TLS══▶ Gateway ──plain──▶ Pod
Passthrough  client ══════════TLS═════════════▶ Pod

protocol: TLS
tls: {mode: Passthrough}
```
