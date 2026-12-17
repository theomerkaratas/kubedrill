source /questions/_shared/exam.sh
eq "Node port 31880" dx-shop service/shop '{.spec.ports[0].nodePort}' 31880
soon "It answers on the node" 'curl -sf -m 3 http://localhost:31880 | grep -qi nginx'
