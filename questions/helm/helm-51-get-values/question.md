# What was this release installed with?

Somebody installed release `app` in Namespace `hx51` with a custom `message`. Find that message and write **only the value** into `/course/hx51/message.txt`.

<details>
<summary>Hint 1</summary>

`helm get values app -n hx51`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values app -n hx51
echo bonjour > /course/hx51/message.txt
```

This is the first thing to run before upgrading a release you did not install.

</details>
