source /questions/_shared/exam.sh
gone "The Deployment is removed" hx-legacy deployment/old-portal-hello
run "The release history still exists" 'helm list -n hx-legacy --uninstalled -q | grep -qx old-portal'
