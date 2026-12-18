# Clone, branch, commit and push with Git

The repository `/srv/lfcs-git/origin.git` has a `main` branch.

- Clone it to `/srv/lfcs-git/work`
- Create the branch `feature/login`
- Add a file `login.txt` with the text `login page`, and commit it with the message `Add login page` (set a name and email in the clone first)
- Push the branch to `origin`. Don't change `main`

<details>
<summary>Hint</summary>

`git config user.name` and `git config user.email` without `--global` set them for the clone only. The first push of a branch: `git push -u origin feature/login`.

</details>

<details>
<summary>Show solution</summary>

```bash
git clone /srv/lfcs-git/origin.git /srv/lfcs-git/work
cd /srv/lfcs-git/work
git config user.name "LFCS Student"
git config user.email student@lfcs.test
git switch -c feature/login
echo 'login page' > login.txt
git add login.txt
git commit -m 'Add login page'
git push -u origin feature/login
```

</details>
