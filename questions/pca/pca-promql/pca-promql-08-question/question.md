What does `topk(3, sum by (pod) (rate(container_cpu_usage_seconds_total[5m])))` return?

- [x] The three Pods with the highest CPU usage
- [ ] The CPU usage of three random Pods, which are picked from the series of the query
- [ ] Every Pod using more than 3 cores of CPU in the last five minutes
- [ ] The third highest sample of all of the series of the container metric

---

`topk` keeps the k series with the largest values.
