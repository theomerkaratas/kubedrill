Your template fails with `nil pointer evaluating interface {}.port`. What is the cause?

- [ ] The chart name is longer than the limit for Kubernetes object names
- [x] `.Values.service` is missing, so `.port` can't be read from it
- [ ] The cluster is too old to support the API of the chart
- [ ] The release already exists in the namespace of the install

---

Add a default in `values.yaml`, or check with `if`.
