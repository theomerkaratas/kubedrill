What does the status CrashLoopBackOff mean?

- [ ] The Pod is waiting for a volume
- [ ] The image is being pulled
- [ ] The node is out of disk space
- [x] A container keeps crashing and the kubelet waits longer between restarts

---

Check `kubectl logs` (with --previous) and `kubectl describe pod`.
