source /questions/_shared/exam.sh
run "Release landing is deployed in hx-fresh" 'helm status landing -n hx-fresh | grep -q deployed'
up "The Deployment is ready" hx-fresh deployment/landing-hello
