source /questions/_shared/exam.sh
helm uninstall landing-v1 -n f-landing 2>/dev/null || true
helm uninstall landing-v2 -n f-landing 2>/dev/null || true
fresh_ns f-landing
fresh_dir /course/sim-f/12
learn_chart /course/sim-f/12/old
helm install landing-v1 /course/sim-f/12/old -n f-landing
learn_chart /course/sim-f/12/new-version
put /course/sim-f/12/new-version/Chart.yaml <<'YAML'
apiVersion: v2
name: hello
description: The new landing page
appVersion: "2.0"
YAML
