# Drill: Which Pod logs the error? (5/5)

In Namespace `drmog25` three Pods are running: `alpha`, `bravo` and `charlie`. Exactly one of them logged an `ERROR`. Write its **name** into `/course/drmog25/answer.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
for p in alpha bravo charlie; do echo "== $p"; kubectl -n drmog25 logs $p; done
echo bravo > /course/drmog25/answer.txt
```

Try the next repetition without looking at the solution.

</details>
