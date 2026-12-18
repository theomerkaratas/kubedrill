You pushed a chart with `helm push web-1.2.0.tgz oci://registry.example.com/charts`. How does a user install it?

- [ ] `helm repo add charts oci://registry.example.com/charts`, then `helm install charts/web`
- [ ] `helm install web registry.example.com/charts/web:1.2.0`
- [x] `helm install web oci://registry.example.com/charts/web --version 1.2.0`
- [ ] `helm pull web:1.2.0` and install `latest`

---

OCI registries are used by their full URL, with no `helm repo add`.
