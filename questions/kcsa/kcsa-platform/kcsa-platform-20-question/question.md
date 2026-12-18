How do Gatekeeper policies for the Open Policy Agent get defined?

- [x] A ConstraintTemplate holds the Rego logic and Constraints apply it with parameters
- [ ] With annotations on Pods, which the API server reads when it admits them
- [ ] With a ConfigMap that is read by the kubelet before it starts a container
- [ ] With a Helm values file that the controller renders into its own rules

---

Gatekeeper runs as a validating admission webhook.
