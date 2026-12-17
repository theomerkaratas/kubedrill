source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q "message: beta" /course/hz59/rev2.yaml && ! grep -q gamma /course/hz59/rev2.yaml'; }
check "rev2.yaml has the values of revision 2" t
