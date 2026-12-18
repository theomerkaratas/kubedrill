A Pod stays in Pending state. What is the most likely cause?

- [x] No node can fit it, for example not enough CPU or memory, or an unmatched nodeSelector
- [ ] The container image has a bug
- [ ] The Service has no endpoints
- [ ] Its logs are too large

---

`kubectl describe pod` shows the scheduler's events, such as FailedScheduling.
