What does `topk(3, sum by (pod) (rate(container_cpu_usage_seconds_total[5m])))` return?

- [x] The three Pods with the highest CPU usage
- [ ] The CPU usage of three random Pods
- [ ] Every Pod using more than 3 cores
- [ ] The third highest sample

---

`topk` keeps the k series with the largest values.
