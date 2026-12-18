Why should you avoid the `latest` tag for images in production?

- [x] It can point to different images over time, so deployments differ
- [ ] It is slower to download than a tag with a fixed version number
- [ ] It is not supported by most public and private container registries
- [ ] It disables rolling updates for every Deployment that uses the image

---

Use a version tag, or better a digest.
