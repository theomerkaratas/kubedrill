source /questions/_shared/exam.sh
like "release-bot owns the fields" px-own configmap/rollout '{.metadata.managedFields[?(@.operation=="Apply")].manager}' '^release-bot$'
