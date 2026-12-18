What is a ServiceAccount used for?

- [ ] To log in the human users who administer the cluster
- [x] To give Pod processes an identity for the API server
- [ ] To pull images from private registries, and for nothing else
- [ ] To store the Secrets of a namespace in an encrypted form

---

Each namespace has a default ServiceAccount. RBAC rules can be bound to it.
