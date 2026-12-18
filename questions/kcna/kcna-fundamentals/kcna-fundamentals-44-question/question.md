Why can it be better to reference an image by digest than by tag?

- [x] A digest always points to the same content, a tag can be moved
- [ ] Digests are shorter than tags, so images are pulled much faster
- [ ] Tags are not allowed in Kubernetes manifests, only in Dockerfiles
- [ ] A digest makes the image smaller, because its layers are compressed

---

Example: nginx@sha256:... A tag such as latest can point to a different image tomorrow.
