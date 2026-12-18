What does image signature verification at admission, for example with Kyverno or the Sigstore policy controller, achieve?

- [x] Only images signed by trusted keys or identities are allowed to run
- [ ] Images are scanned for vulnerabilities, and those with a known flaw are blocked
- [ ] Images are made smaller, because the signatures replace the repeated layers
- [ ] Images are pulled faster, since signed images are cached by the nodes of the cluster

---

Signing proves who published the image and that it was not changed. Scanning is a separate control.
