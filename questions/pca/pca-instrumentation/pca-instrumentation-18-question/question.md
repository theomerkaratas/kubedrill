Why is an "info" metric such as `app_build_info` usually set to the constant value 1?

- [ ] It marks the target as down
- [ ] It counts restarts
- [ ] Prometheus only stores ones
- [x] The information is carried in its labels and can be joined onto other series

---

Version, commit and similar values go into labels.
