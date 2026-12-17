source /questions/_shared/learn.sh
check "Only Egress is restricted" is np11 networkpolicy/no-egress '{.spec.policyTypes}' '["Egress"]'
