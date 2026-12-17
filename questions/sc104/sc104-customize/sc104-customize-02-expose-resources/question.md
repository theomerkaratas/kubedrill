# Expose container resources as a value

Users of the chart in `/course/sc104/customize/2/hello` want to set requests and limits for the `web` container.

1. Add a `resources` value, defaulting to a memory request of `32Mi`
2. Render the whole value as the container's `resources`, so that any key a user adds is passed through

<details>
<summary>Hint</summary>

Count the spaces in front of `image:` in the Deployment template.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/customize/2/hello
printf 'resources:\n  requests:\n    memory: 32Mi\n' >> values.yaml
cat >> templates/deployment.yaml <<'EOF'
          resources:
            {{- toYaml .Values.resources | nindent 12 }}
EOF
```

</details>
