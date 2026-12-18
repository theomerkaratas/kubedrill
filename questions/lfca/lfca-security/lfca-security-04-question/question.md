What is the right way for a service to store user passwords?

- [x] As salted hashes made with a slow password hashing algorithm
- [ ] In plain text, in a protected database
- [ ] Encrypted with one key that all administrators know
- [ ] As a simple unsalted checksum

---

A hash cannot be reversed, and the salt stops the same password from giving the same hash.
