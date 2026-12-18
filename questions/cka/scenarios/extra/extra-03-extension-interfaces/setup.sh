source /questions/_shared/exam.sh
fresh_dir /course/extra-03
for d in csi.kubedrill.test ebs.kubedrill.test files.kubedrill.test; do
  kubectl apply -f - <<EOF
apiVersion: storage.k8s.io/v1
kind: CSIDriver
metadata: {name: $d}
spec: {attachRequired: false}
EOF
done
