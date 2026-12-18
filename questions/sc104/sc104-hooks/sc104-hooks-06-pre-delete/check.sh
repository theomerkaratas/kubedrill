source /questions/_shared/exam.sh
run "The release is uninstalled" '! helm status web -n sc104-hooks-6'
run "The hook template is in the chart" 'grep -q "pre-delete" /course/sc104/hooks/6/hello/templates/goodbye-job.yaml'
eq "The Job web-goodbye finished" sc104-hooks-6 job/web-goodbye '{.status.succeeded}' 1
gone "The Deployment of the release is gone" sc104-hooks-6 deploy/web-hello
