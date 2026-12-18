How can a Deployment restart when only the content of a ConfigMap in the chart changes?

- [ ] Set `restart: true`
- [x] Add an annotation with `{{ include (print $.Template.BasePath "/configmap.yaml") . | sha256sum }}` to the Pod template
- [ ] Use `kubectl rollout` in the chart
- [ ] Add `helm.sh/restart` to the ConfigMap

---

A changed checksum changes the Pod template, so a new rollout starts.
