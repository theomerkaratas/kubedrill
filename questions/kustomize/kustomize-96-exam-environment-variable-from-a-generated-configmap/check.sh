source /questions/_shared/exam.sh
like "envFrom points at the hashed ConfigMap" kx-env deployment/web '{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}' '^flags-[a-z0-9]+$'
soon "The variable is set in the running container" 'kubectl -n kx-env exec deploy/web -- env | grep -qx FEATURE_X=on'
