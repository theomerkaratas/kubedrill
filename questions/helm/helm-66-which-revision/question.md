# Which upgrade broke it?

Release `app` is installed in Namespace `hz66` from the chart in `/course/hz66/chart`. It has 5 revisions. At some point the image tag was changed to `does-not-exist`. Write the **number of the first revision with that tag** into `/course/hz66/revision.txt`.

<details>
<summary>Hint 1</summary>

Check `helm get values` for each revision.

</details>

<details>
<summary>Show solution</summary>

```bash
for r in 1 2 3 4 5; do echo "== $r"; helm get values app -n hz66 --revision $r; done
echo 3 > /course/hz66/revision.txt
```

The right rollback target is the revision just before this one.

</details>
