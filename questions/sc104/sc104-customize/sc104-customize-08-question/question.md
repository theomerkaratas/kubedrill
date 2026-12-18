What does `helm template web ./chart -f prod.yaml > out.yaml` produce?

- [ ] A new release called `web` that is installed in the current namespace
- [x] The rendered manifests with the values of `prod.yaml`, nothing installed
- [ ] A packaged chart archive that is written to `out.yaml`
- [ ] A values file that holds all the defaults of the chart

---

`helm template` only renders locally.
