What is the role of a policy engine such as Kyverno or OPA Gatekeeper?

- [ ] Balance traffic between Pods, using rules that depend on the labels of each Pod
- [ ] Schedule Pods onto nodes, according to the rules of the platform team
- [ ] Build container images from the source, and check them against its rules
- [x] Evaluate resources against rules and reject or report those that violate them

---

They usually run as admission controllers and can also audit existing resources.
