Which command installs a chart with an overriding values file?

- [ ] helm apply ./mychart --values values.yaml
- [ ] helm create myrelease ./mychart -f values.yaml
- [ ] helm run ./mychart --set-file values.yaml
- [x] helm install myrelease ./mychart -f values.yaml

---

`--set key=value` overrides single values. Use `helm upgrade` to change an existing release.
