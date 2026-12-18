How can a Deployment restart when only the content of a ConfigMap in the chart changes?

- [ ] Set `restart: true` in the Deployment spec of the chart
- [x] Add a `sha256sum` of the ConfigMap as an annotation on the Pod template
- [ ] Run `kubectl rollout restart` from a hook after every `helm upgrade`
- [ ] Add the annotation `helm.sh/restart` to the ConfigMap itself

---

A changed checksum changes the Pod template, so a new rollout starts.
