Which practice most reduces the attack surface of a container image?

- [ ] Running as root for compatibility, so that no file of the image is out of reach
- [ ] Tagging the image latest, so that the newest fixes are always picked up at start
- [x] Using a minimal or distroless base image
- [ ] Adding debugging tools to the image, so that problems can be found in production

---

Fewer packages mean fewer vulnerabilities and fewer tools for an attacker.
