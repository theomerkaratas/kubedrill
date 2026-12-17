# Why does nothing run there?

Write the key of the taint that keeps ordinary Pods off `cka-control-plane` to `/course/nodes/39/taint.txt`.

<details>
<summary>Hint</summary>

`kubectl describe node cka-control-plane`

</details>

<details>
<summary>Show solution</summary>

```bash
echo node-role.kubernetes.io/control-plane > /course/nodes/39/taint.txt
```

</details>
