Why deploy by image digest instead of a mutable tag?

- [x] A digest always refers to exactly the same content
- [ ] Tags cannot be used in Kubernetes, because the API server rejects them in Pods
- [ ] A digest enables autoscaling, since the HPA reads the digest of each image
- [ ] A digest makes pulls unauthenticated, as the registry skips the check for them

---

A tag can be moved to different content after it was tested.
