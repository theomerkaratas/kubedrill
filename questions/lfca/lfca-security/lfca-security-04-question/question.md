What is the right way for a service to store user passwords?

- [x] As salted hashes made with a slow password hashing algorithm
- [ ] In plain text, in a database that is protected by a firewall
- [ ] Encrypted with one key that all the administrators of the service know
- [ ] As a simple unsalted checksum, which is fast to compute

---

A hash cannot be reversed, and the salt stops the same password from giving the same hash.
