Your template fails with `nil pointer evaluating interface {}.port`. What is the cause?

- [ ] The chart name is too long
- [x] A value like `.Values.service` is missing, so `.port` can't be read from it
- [ ] The cluster is too old
- [ ] The release already exists

---

Add a default in `values.yaml`, or check with `if`.
