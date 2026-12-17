source /questions/_shared/exam.sh
helm uninstall newsletter-v1 -n i-news 2>/dev/null || true
helm uninstall newsletter-v2 -n i-news 2>/dev/null || true
fresh_ns i-news
fresh_dir /course/sim-i/4
learn_chart /course/sim-i/4/old
helm install newsletter-v1 /course/sim-i/4/old -n i-news
learn_chart /course/sim-i/4/next-release
put /course/sim-i/4/next-release/Chart.yaml <<'YAML'
apiVersion: v2
name: hello
version: two
YAML
