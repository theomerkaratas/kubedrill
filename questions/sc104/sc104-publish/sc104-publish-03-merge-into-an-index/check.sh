source /questions/_shared/exam.sh
run "0.1.0 is still listed" 'grep -q "https://charts.example.test/hello-0.1.0.tgz" /course/sc104/publish/3/new/index.yaml'
run "0.2.0 is listed" 'grep -q "https://charts.example.test/hello-0.2.0.tgz" /course/sc104/publish/3/new/index.yaml'
