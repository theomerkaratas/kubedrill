source /questions/_shared/constraint.sh
up "invoicer is running" billing deploy/invoicer
run "DB_HOST is postgres.internal inside the container" 'kubectl -n billing exec deploy/invoicer -- printenv DB_HOST | grep -qx postgres.internal'
frozen "Deployment invoicer was not touched" t03 deploy/invoicer billing "$SAME_SPEC"
