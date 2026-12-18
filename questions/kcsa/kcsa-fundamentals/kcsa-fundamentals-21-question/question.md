How are Secrets most safely given to an application?

- [ ] As command-line arguments, which are visible to anyone who can list the processes
- [ ] As labels on the Pod, from which the application reads them at start
- [x] As files from a mounted volume, limited to the containers that need them
- [ ] Baked into the image, so that each container has them when it is started

---

Environment variables and arguments leak more easily into logs, dumps and process listings.
