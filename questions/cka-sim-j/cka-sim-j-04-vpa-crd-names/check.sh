source /questions/_shared/exam.sh
run "Both CRD names are listed, one per line" '[ "$(sed "s/[[:space:]]*$//" /course/sim-j/4/vpa-crds.txt | grep . | sort)" = "$(kubectl get crd -o name | grep -i verticalpodautoscaler | cut -d/ -f2 | sort)" ]'
