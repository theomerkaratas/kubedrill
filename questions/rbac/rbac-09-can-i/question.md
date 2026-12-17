# Find out what someone can do

ServiceAccount `bot` in Namespace `rb09` was set up by someone who has left. Without changing anything, find out which **one** of these resources it is allowed to `delete`: `pods`, `configmaps`, `services` or `secrets`.

Write that word into `/course/rb09/answer.txt`.

<details>
<summary>Hint 1</summary>

`kubectl auth can-i --list --as=system:serviceaccount:rb09:bot -n rb09`

</details>

<details>
<summary>Hint 2</summary>

Look for the row whose verbs contain `delete`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl auth can-i --list --as=system:serviceaccount:rb09:bot -n rb09
echo services > /course/rb09/answer.txt
```

`--as` is called impersonation. As admin you can ask any question from anyone else's point of view.

</details>
