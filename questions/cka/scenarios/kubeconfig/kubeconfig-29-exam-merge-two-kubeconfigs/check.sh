source /questions/_shared/exam.sh
run "Contexts of both files" '[ "$(kubectl config --kubeconfig=/course/kubeconfig-29/merged get-contexts -o name | sort | tr "\n" " ")" = "dev edge prod stage " ]'
