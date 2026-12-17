# How many are there?

Count the `Report` objects of group `cr15.example.com` in the **whole cluster**, and write the number into `/course/cr15/count.txt`.

<details>
<summary>Hint 1</summary>

They are not all in the same Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get reports.cr15.example.com -A
echo 3 > /course/cr15/count.txt
```

Without `-A` you would have found two and been sure of it.

</details>
