Why is an "info" metric such as `app_build_info` usually set to the constant value 1?

- [ ] It marks the target as down, and an alert is then sent when the value is one
- [ ] It counts the restarts of the process, and increases by one for each new start
- [ ] Prometheus only stores ones, and zero values are dropped before they are written
- [x] The information is carried in its labels and can be joined onto other series

---

Version, commit and similar values go into labels.
