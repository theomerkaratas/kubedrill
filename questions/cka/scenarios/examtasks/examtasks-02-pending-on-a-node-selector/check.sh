source /questions/_shared/constraint.sh
up "reports is running" analytics deploy/reports
frozen "Deployment reports was not touched" t02 deploy/reports analytics "$SAME_SPEC"
