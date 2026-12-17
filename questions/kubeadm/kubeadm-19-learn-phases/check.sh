source /questions/_shared/learn.sh
check "Your CA exists" on "$CONTROLPLANE" 'test -f /course/ka19/pki/ca.crt -a -f /course/ka19/pki/ca.key'
check "apiserver-kubelet-client.crt is signed by your CA" on "$CONTROLPLANE" 'openssl verify -CAfile /course/ka19/pki/ca.crt /course/ka19/pki/apiserver-kubelet-client.crt'
check "It is your own CA, not a copy of the cluster's" on "$CONTROLPLANE" '! cmp -s /course/ka19/pki/ca.crt /etc/kubernetes/pki/ca.crt'
check "You did not create the other certificates" on "$CONTROLPLANE" '! test -f /course/ka19/pki/apiserver.crt'
