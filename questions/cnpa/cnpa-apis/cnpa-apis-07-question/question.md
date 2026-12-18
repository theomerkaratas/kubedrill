What does a finalizer do?

- [x] Blocks removal of an object until a controller has finished its cleanup
- [ ] Marks an object as read-only once its controller has finished with it
- [ ] Sets the image pull policy of the Pods that the object creates
- [ ] Selects the nodes on which the Pods of the object are scheduled

---

Deletion sets deletionTimestamp; the object goes away once all finalizers are removed.
