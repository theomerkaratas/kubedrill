What is the recommended way to report a status that can be one of a few states?

- [ ] A counter of characters in the status text, which is increased on each change
- [ ] A new metric name for every request, so that each of the states has its own name
- [ ] A label containing the full error message, which changes with each of the failures
- [x] One series per state with a state label, valued 1 for the current state and 0 otherwise

---

kube_pod_status_phase works this way.
