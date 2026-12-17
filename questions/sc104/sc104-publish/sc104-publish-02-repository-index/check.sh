source /questions/_shared/exam.sh
run "index.yaml exists" 'test -f /course/sc104/publish/2/repo/index.yaml'
run "The download URL is right" 'grep -q "https://charts.example.test/stable/hello-0.1.0.tgz" /course/sc104/publish/2/repo/index.yaml'
