# Write a Dockerfile

On the control plane, write a file `/course/ckad/dockerfile/Dockerfile` that:

- starts `FROM alpine:3.20`
- sets the environment variable `APP_ENV` to `production`
- sets the working directory to `/app`
- creates a user `app` with UID `10001` (`adduser -D -u 10001 app`) in a `RUN` instruction
- switches to that user by its UID with `USER`
- documents port `8080` with `EXPOSE`
- has the exec-form entrypoint `["/bin/echo"]` and the default argument `["hello"]` as `CMD`

Nothing has to be built.

<details>
<summary>Hint 1</summary>

Use the exec (JSON array) form for `ENTRYPOINT` and `CMD`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/ckad/dockerfile/Dockerfile <<'EOF'
FROM alpine:3.20
ENV APP_ENV=production
WORKDIR /app
RUN adduser -D -u 10001 app
USER 10001
EXPOSE 8080
ENTRYPOINT ["/bin/echo"]
CMD ["hello"]
EOF
```

`USER` comes after the `RUN` that needs root. A numeric `USER` also works with `runAsNonRoot` in Kubernetes, which cannot verify a user name.

</details>
