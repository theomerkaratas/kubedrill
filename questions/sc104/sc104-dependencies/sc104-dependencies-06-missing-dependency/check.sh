source /questions/_shared/exam.sh
run "The chart renders" 'helm template web /course/sc104/dependencies/6/hello >/dev/null'
run "The cache subchart is rendered" 'helm template web /course/sc104/dependencies/6/hello | grep -q "name: web-cache"'
run "The subchart is in charts/" 'ls /course/sc104/dependencies/6/hello/charts/cache-0.1.0.tgz'
run "Chart.lock exists" 'test -f /course/sc104/dependencies/6/hello/Chart.lock'
run "Chart.yaml still declares the dependency" 'grep -q "name: cache" /course/sc104/dependencies/6/hello/Chart.yaml && grep -q "file://../cache" /course/sc104/dependencies/6/hello/Chart.yaml'
