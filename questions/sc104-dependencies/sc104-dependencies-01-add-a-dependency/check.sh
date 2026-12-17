source /questions/_shared/exam.sh
run "Chart.lock exists" 'test -f /course/sc104/dependencies/1/hello/Chart.lock'
run "The subchart is vendored" 'test -f /course/sc104/dependencies/1/hello/charts/cache-0.1.0.tgz'
run "hello renders the cache Deployment" 'helm template web /course/sc104/dependencies/1/hello | grep -q "name: web-cache"'
