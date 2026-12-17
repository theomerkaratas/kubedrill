How are Secrets most safely given to an application?

- [ ] As command-line arguments
- [ ] As labels on the Pod
- [x] As files from a mounted volume, limited to the containers that need them
- [ ] Baked into the image

---

Environment variables and arguments leak more easily into logs, dumps and process listings.
