source /questions/_shared/exam.sh
run "leak42 is revoked" '! kubeadm token list | grep -q "^leak42\."'
run "keep42 still exists" 'kubeadm token list | grep -q "^keep42\."'
