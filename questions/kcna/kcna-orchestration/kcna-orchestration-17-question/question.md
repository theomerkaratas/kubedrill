A Pod stays in Pending state. What is the most likely cause?

- [x] No node can fit it, such as too little CPU or memory, or a nodeSelector
- [ ] The container image has a bug that makes the application stop at once
- [ ] The Service in front of the Pod has no endpoints for the Pod yet
- [ ] Its logs have become too large for the disk of the node to hold

---

`kubectl describe pod` shows the scheduler's events, such as FailedScheduling.
