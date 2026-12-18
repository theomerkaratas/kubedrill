What does ImagePullBackOff usually point to?

- [ ] A full disk on the control plane
- [x] A wrong image name or tag, or missing registry credentials
- [ ] A failing liveness probe
- [ ] A NetworkPolicy denying traffic

---

Look at the events of `kubectl describe pod` for the exact error.
