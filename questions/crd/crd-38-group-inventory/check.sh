source /questions/_shared/exam.sh
run "Both names" '[ "$(sort /course/crd/38/crds.txt | xargs)" = "alphas.c38.kubedrill.io bravos.c38.kubedrill.io" ]'
