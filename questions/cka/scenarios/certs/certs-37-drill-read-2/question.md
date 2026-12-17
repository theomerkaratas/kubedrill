# Drill: Find the name in a certificate (2/5)

Write the **Common Name** of `/course/drces37/mystery.crt` (only the name) into `/course/drces37/answer.txt`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /course/drces37/mystery.crt -noout -subject
echo grafana.local > /course/drces37/answer.txt
```

Try the next repetition without looking at the solution.

</details>
