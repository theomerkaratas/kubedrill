source /questions/_shared/learn.sh
check "Not-ready addresses are published" is sv13 service/peers '{.spec.publishNotReadyAddresses}' 'true'
