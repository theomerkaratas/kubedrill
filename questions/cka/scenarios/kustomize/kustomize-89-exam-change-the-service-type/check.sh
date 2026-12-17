source /questions/_shared/exam.sh
eq "Type is NodePort" kx-np service/web '{.spec.type}' NodePort
eq "Node port is 31777" kx-np service/web '{.spec.ports[0].nodePort}' 31777
