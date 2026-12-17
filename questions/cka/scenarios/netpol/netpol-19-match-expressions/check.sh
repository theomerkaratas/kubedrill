source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "one can reach api on port 80" allowed np19/one np19/api 80
check "two can reach api on port 80" allowed np19/two np19/api 80
check "three cannot reach api on port 80" blocked np19/three np19/api 80
