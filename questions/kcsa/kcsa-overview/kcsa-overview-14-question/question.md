Why deploy images by digest?

- [ ] A tag cannot be used in Kubernetes, and the API server rejects Pods that use one
- [ ] A digest makes the image smaller, because it leaves out the layers of the base
- [x] A digest identifies exact content, while a tag can be moved to another image
- [ ] A digest encrypts the image, so that only the node with the key can start it

---

With `image@sha256:...` what was scanned is what runs.
