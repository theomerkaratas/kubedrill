source /questions/_shared/constraint.sh
run "The file can list Pods, with no other flags" 'env -u KUBECONFIG kubectl --kubeconfig /course/hard/1/shipper.kubeconfig get pods'
run "It authenticates as the ServiceAccount" 'env -u KUBECONFIG kubectl --kubeconfig /course/hard/1/shipper.kubeconfig auth whoami | grep -q "system:serviceaccount:hard-onboard:shipper"'
run "It may read logs" 'env -u KUBECONFIG kubectl --kubeconfig /course/hard/1/shipper.kubeconfig auth can-i get pods --subresource=log'
run "It may not read Secrets" '! env -u KUBECONFIG kubectl --kubeconfig /course/hard/1/shipper.kubeconfig auth can-i get secrets'
run "It may not delete Pods" '! env -u KUBECONFIG kubectl --kubeconfig /course/hard/1/shipper.kubeconfig auth can-i delete pods'
run "The API server certificate is verified" 'grep -q certificate-authority-data /course/hard/1/shipper.kubeconfig && ! grep -q insecure-skip /course/hard/1/shipper.kubeconfig'
