What does ImagePullBackOff usually point to?

- [ ] A full disk on the control plane node that runs the API server
- [x] A wrong image name or tag, or missing registry credentials
- [ ] A failing liveness probe of the main container in the Pod
- [ ] A NetworkPolicy that denies the traffic from the Pod to the registry

---

Look at the events of `kubectl describe pod` for the exact error.
