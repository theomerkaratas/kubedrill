source /questions/_shared/exam.sh
run "The package exists" 'test -f /course/sc104/publish/1/dist/hello-0.2.0.tgz'
run "It has appVersion 1.1" 'helm show chart /course/sc104/publish/1/dist/hello-0.2.0.tgz | grep -Eqx "appVersion: .?1.1.?"'
