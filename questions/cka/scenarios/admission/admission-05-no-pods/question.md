# The Deployment with no Pods

Deployment `web` in Namespace `ad05` shows `0/1` and there are no Pods. Find out which admission plugin is refusing them, and write the **Pod Security level** that is being enforced into `/course/ad05/level.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n ad05 describe rs`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ad05 get events --field-selector reason=FailedCreate || true
echo restricted > /course/ad05/level.txt
```

No Pods and no errors on the Deployment: look one level down.

</details>
