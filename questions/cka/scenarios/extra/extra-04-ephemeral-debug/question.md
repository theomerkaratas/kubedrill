# Debug a Pod that has no shell

Pod `ledger` in Namespace `extra-debug` runs an image with no shell and no tools, so you cannot `exec` into it. Its container is called `main`.

Attach an **ephemeral container** named `inspector` to the Pod, image `busybox:1.36`, which targets container `main`. Use it to read the value of the environment variable `MODE` of the process of `main`, and write that value (only the value) to `/course/extra-04/mode`.

The Pod must not be restarted or recreated.

**Constraints**
- Do **not** restart or recreate the Pod

<details>
<summary>Hint</summary>

`kubectl debug --target=main` shares the process namespace. The environment of process 1 is in `/proc/1/environ`, separated by NUL characters.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/extra-04
kubectl -n extra-debug debug ledger -c inspector --image=busybox:1.36 --target=main -- sh -c "tr '\0' '\n' < /proc/1/environ | grep '^MODE=' | cut -d= -f2"
sleep 5
kubectl -n extra-debug logs ledger -c inspector | tr -d '[:space:]' > /course/extra-04/mode
```

</details>
