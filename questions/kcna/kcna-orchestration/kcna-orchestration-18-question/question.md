What does the status CrashLoopBackOff mean?

- [ ] The Pod is waiting for a volume to be attached to its node first
- [ ] The image is being pulled from the registry, and the pull is slow
- [ ] The node that runs the Pod has run out of disk space for its logs
- [x] A container keeps crashing and the kubelet waits longer between restarts

---

Check `kubectl logs` (with --previous) and `kubectl describe pod`.
