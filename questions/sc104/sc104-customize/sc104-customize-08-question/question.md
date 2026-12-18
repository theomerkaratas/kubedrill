What does `helm template web ./chart -f prod.yaml > out.yaml` produce?

- [ ] A release called `web` in the cluster
- [x] The rendered manifests with the values of `prod.yaml`, without installing anything
- [ ] A packaged chart
- [ ] A values file with all defaults

---

`helm template` only renders locally.
