**RBAC** grants verbs on resources. A Role lives in a Namespace, a RoleBinding gives it to a user, group or ServiceAccount. `kubectl auth can-i <verb> <resource> --as=<user>` tests the result.
