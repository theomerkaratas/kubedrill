source /questions/_shared/exam.sh
soon "The variables are set" '[ "$(kubectl -n cx-pay exec charger -- sh -c "echo \$PAY_USER:\$PAY_REGION")" = "svc-pay:eu1" ]'
