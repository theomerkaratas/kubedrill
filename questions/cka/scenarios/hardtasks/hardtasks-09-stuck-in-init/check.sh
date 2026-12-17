source /questions/_shared/constraint.sh
up "consumer is ready" hard-init deploy/consumer
frozen "Deployment consumer was not touched" h09a deploy/consumer hard-init "$SAME_SPEC"
frozen "Deployment rates-backend was not touched" h09b deploy/rates-backend hard-init "$SAME_SPEC"
