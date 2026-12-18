Which object does a Deployment create and manage to keep the right number of Pods running?

- [x] A ReplicaSet
- [ ] A StatefulSet
- [ ] A DaemonSet
- [ ] A Job

---

A Deployment owns ReplicaSets, one per revision. During a rolling update it scales the new one up and the old one down.
