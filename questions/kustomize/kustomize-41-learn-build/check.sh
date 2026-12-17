source /questions/_shared/learn.sh
both() { on "$CONTROLPLANE" 'f=/course/k41/out.yaml; grep -q "kind: Deployment" $f && grep -q "kind: Service" $f'; }
check "out.yaml contains the Deployment and the Service" both
ns() { [ "$(on "$CONTROLPLANE" "grep -c 'namespace: k41' /course/k41/out.yaml")" = 2 ]; }
check "Both objects got namespace k41" ns
check "The original files were not edited" on "$CONTROLPLANE" '! grep -q namespace /course/k41/deployment.yaml /course/k41/service.yaml'
empty() { ! kubectl -n k41 get deployment web; }
check "Nothing was deployed" empty
