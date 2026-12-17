source /questions/_shared/exam.sh
run "The release has the right image tag" 'helm get manifest shop -n sc104-testing-3 | grep -q "nginx:1.27-alpine"'
run "The message is still open" 'helm get manifest shop -n sc104-testing-3 | grep -Eq "message: .?open"'
up "The Deployment is ready" sc104-testing-3 deploy/shop-hello
