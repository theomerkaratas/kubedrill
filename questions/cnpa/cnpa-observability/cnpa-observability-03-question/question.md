What are Kubernetes Events best suited for?

- [x] Short-lived records of what happened to objects, such as a failed scheduling attempt
- [ ] Measuring p99 latency of the requests that the services of the cluster receive
- [ ] Long-term audit storage, with a record of every change made to the objects
- [ ] Storing application logs, which the kubelet collects from the containers

---

Events expire, after one hour by default.
