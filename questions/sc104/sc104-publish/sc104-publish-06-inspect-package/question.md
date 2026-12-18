# Read a packaged chart without unpacking it

The directory `/course/sc104/publish/6/out` has a packaged chart `hello-2.3.1.tgz`. Without unpacking it, write its **version** into `/course/sc104/publish/6/version.txt` and the default value of **`replicas`** into `/course/sc104/publish/6/replicas.txt`. Both files hold the bare value only.

<details>
<summary>Hint</summary>

`helm show chart <archive>` and `helm show values <archive>`, then `awk` or `grep`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm show chart /course/sc104/publish/6/out/hello-2.3.1.tgz | awk '/^version:/{print $2}' > /course/sc104/publish/6/version.txt
helm show values /course/sc104/publish/6/out/hello-2.3.1.tgz | awk '/^replicas:/{print $2}' > /course/sc104/publish/6/replicas.txt
```

</details>
