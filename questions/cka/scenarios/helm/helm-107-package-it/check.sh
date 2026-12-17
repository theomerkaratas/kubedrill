source /questions/_shared/exam.sh
run "hello-2.5.1.tgz exists" 'test -s /course/helm/107/out/hello-2.5.1.tgz'
run "Chart.yaml is unchanged" 'grep -q "^version: 0.1.0" /course/helm/107/chart/Chart.yaml'
