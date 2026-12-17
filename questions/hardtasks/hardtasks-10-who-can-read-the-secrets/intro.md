`kubectl auth can-i --as=system:serviceaccount:<ns>:<name>` answers for any ServiceAccount. Permissions come from bindings, so revoking means finding the binding.
