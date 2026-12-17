source /questions/_shared/exam.sh
run "hello-2.3.0.tgz exists" 'test -f /course/sc104/publish/5/dist/hello-2.3.0.tgz'
run "Its app version is 7.1" 'helm show chart /course/sc104/publish/5/dist/hello-2.3.0.tgz | grep -Eq "^appVersion: .?7.1.?$"'
run "Chart.yaml is unchanged" 'grep -qx "version: 0.1.0" /course/sc104/publish/5/hello/Chart.yaml'
