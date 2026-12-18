Which update strategy do Deployments use by default?

- [ ] Recreate
- [ ] BlueGreen
- [x] RollingUpdate
- [ ] Canary

---

RollingUpdate replaces Pods gradually, controlled by maxSurge and maxUnavailable. Recreate stops all old Pods first.
