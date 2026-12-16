# Give the app its permissions

In `/course/k29` there is a kustomization for Deployment `reporter`, which needs to read Pods in its own Namespace `k-reporting`. The Namespace already exists.

Extend the kustomization so that it also creates:

1. ServiceAccount `reporter`
2. Role `pod-reader` which allows `get` and `list` on Pods
3. RoleBinding `pod-reader` which binds that Role to that ServiceAccount

The Deployment must run with the new ServiceAccount. Deploy everything.

<details>
<summary>Hint 1</summary>

You don't have to write RBAC manifests by hand. `kubectl create` can generate all three.

</details>

<details>
<summary>Hint 2</summary>

`kubectl create serviceaccount|role|rolebinding ... --dry-run=client -o yaml > file.yaml`, add the files to `resources`, and patch `serviceAccountName` into the Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k29
kubectl create serviceaccount reporter --dry-run=client -o yaml > serviceaccount.yaml
kubectl create role pod-reader --verb=get,list --resource=pods --dry-run=client -o yaml > role.yaml
kubectl create rolebinding pod-reader --role=pod-reader --serviceaccount=k-reporting:reporter --dry-run=client -o yaml > rolebinding.yaml

cat > kustomization.yaml <<EOF
namespace: k-reporting
resources:
  - deployment.yaml
  - serviceaccount.yaml
  - role.yaml
  - rolebinding.yaml
patches:
  - target:
      kind: Deployment
      name: reporter
    patch: |-
      - op: add
        path: /spec/template/spec/serviceAccountName
        value: reporter
EOF

kubectl apply -k .
kubectl auth can-i list pods -n k-reporting --as=system:serviceaccount:k-reporting:reporter
```

Generating manifests with `kubectl create ... --dry-run=client -o yaml` is much faster in the exam than writing RBAC by hand.

</details>
