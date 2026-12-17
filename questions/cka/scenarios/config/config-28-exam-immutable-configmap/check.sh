source /questions/_shared/exam.sh
eq "It is immutable" cx-rates configmap/tax-rates '{.immutable}' true
eq "DE is 19" cx-rates configmap/tax-rates '{.data.DE}' 19
eq "TR is 20" cx-rates configmap/tax-rates '{.data.TR}' 20
