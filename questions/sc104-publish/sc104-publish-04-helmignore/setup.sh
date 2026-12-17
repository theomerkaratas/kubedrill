source /questions/_shared/exam.sh
d=/course/sc104/publish/4
fresh_dir $d
learn_chart $d/hello
put $d/hello/local-secrets.env <<'ENV'
TOKEN=not-for-publishing
ENV
on "$CONTROLPLANE" "mkdir -p $d/dist"
