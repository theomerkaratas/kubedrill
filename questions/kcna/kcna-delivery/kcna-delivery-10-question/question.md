What is the difference between push-based and pull-based deployment?

- [ ] Pull-based needs no Git repository, because the agent already knows the state
- [ ] Push-based can only deploy to virtual machines, and never to containers or clusters
- [x] Pull-based: an agent in the cluster fetches the state, push-based: a pipeline pushes
- [ ] There is no difference, since both names describe the same way of working today

---

GitOps tools are pull-based, so the cluster credentials do not have to be given to the CI system.
