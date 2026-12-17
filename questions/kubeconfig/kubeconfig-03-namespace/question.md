# Stop typing -n

You work on the file `/course/kc03/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc03/config`.

Make context `admin` use Namespace `kc03` by default.

<details>
<summary>Hint 1</summary>

`set-context admin --namespace=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc03/config config set-context admin --namespace=kc03
```

With `--current` instead of a name, it changes whichever context is active.

</details>
