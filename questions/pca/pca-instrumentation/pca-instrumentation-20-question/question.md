What is the recommended way to report a status that can be one of a few states?

- [ ] A counter of characters
- [ ] A new metric name for every request
- [ ] A label containing the full error message
- [x] One series per state with a state label, valued 1 for the current state and 0 otherwise

---

kube_pod_status_phase works this way.
