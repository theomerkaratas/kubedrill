How should etcd authenticate its clients?

- [x] With client certificates (mutual TLS)
- [ ] It should not authenticate them
- [ ] With a shared password in a ConfigMap
- [ ] By source IP address only

---

`--client-cert-auth=true` with a trusted CA rejects clients without a valid certificate.
