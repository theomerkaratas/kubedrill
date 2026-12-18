When do admission controllers act on an API request?

- [ ] Before authentication
- [x] After authentication and authorization, before the object is saved
- [ ] Only when a Pod starts running
- [ ] Only for reads

---

They can validate or mutate a request. Admission webhooks extend this.
