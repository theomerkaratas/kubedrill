source /questions/_shared/exam.sh
run "Value is one less than wx-platform" '[ "$(kubectl get pc wx-payments -o jsonpath={.value})" = 742999 ]'
eq "payments uses it" wx-pay deployment/payments '{.spec.template.spec.priorityClassName}' wx-payments
