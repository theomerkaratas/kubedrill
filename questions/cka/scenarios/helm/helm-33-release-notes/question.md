# Where was that URL again?

Release `console` in Namespace `team-orca` printed the address of its admin page when it was installed. Nobody wrote it down.

1. Get the notes of the Release and save them to `/course/33/notes.txt`
2. Write only the admin URL to `/course/33/url.txt`

<details>
<summary>Hint 1</summary>

The notes are stored with the Release, so you can read them again at any time.

</details>

<details>
<summary>Hint 2</summary>

`helm get notes <release> -n <ns>`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get notes console -n team-orca
helm get notes console -n team-orca > /course/33/notes.txt
grep -o 'http://[^ ]*' /course/33/notes.txt > /course/33/url.txt
cat /course/33/url.txt
```

`helm get` has several subcommands: `values`, `manifest`, `notes`, `hooks`, `metadata` and `all`.

</details>
