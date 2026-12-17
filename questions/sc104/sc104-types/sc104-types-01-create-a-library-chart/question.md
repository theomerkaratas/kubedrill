# Write a library chart

Create a library chart in `/course/sc104/types/1/common`:

- Chart name `common`, version `0.1.0`
- It defines a named template `common.labels` which outputs the label `team: platform`

<details>
<summary>Hint</summary>

Files in `templates/` whose name starts with `_` are not rendered as manifests.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/sc104/types/1/common/templates && cd /course/sc104/types/1/common
cat > Chart.yaml <<'EOF'
apiVersion: v2
name: common
type: library
version: 0.1.0
EOF
cat > templates/_labels.tpl <<'EOF'
{{- define "common.labels" -}}
team: platform
{{- end -}}
EOF
```

</details>
