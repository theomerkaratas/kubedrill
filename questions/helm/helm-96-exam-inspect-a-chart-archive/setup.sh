source /questions/_shared/exam.sh
fresh_dir /course/helm-96
learn_chart /course/helm-96/chart
node_sh <<'KUBEDRILL_SETUP'
sed -i 's/^message:.*/message: bonjour/' /course/helm-96/chart/values.yaml
sed -i 's/^appVersion:.*/appVersion: "7.3.1"/' /course/helm-96/chart/Chart.yaml
helm package /course/helm-96/chart -d /course/helm-96/incoming >/dev/null
rm -rf /course/helm-96/chart
KUBEDRILL_SETUP
