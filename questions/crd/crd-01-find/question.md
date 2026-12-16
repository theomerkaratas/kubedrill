# Which CRD is this?

Someone installed a custom resource type from the API group `cr01.example.com`.

1. Write the full **name of the CRD** into `/course/cr01/crd.txt`
2. Write its **Kind** into `/course/cr01/kind.txt`

<details>
<summary>Hint 1</summary>

`kubectl get crd | grep cr01`

</details>

<details>
<summary>Hint 2</summary>

`kubectl api-resources --api-group=cr01.example.com`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl api-resources --api-group=cr01.example.com
echo backups.cr01.example.com > /course/cr01/crd.txt
echo Backup > /course/cr01/kind.txt
```

A CRD is always named `<plural>.<group>`.

</details>
