source /questions/_shared/learn.sh
check "externalTrafficPolicy is Local" is sv12 service/web '{.spec.externalTrafficPolicy}' 'Local'
