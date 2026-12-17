source /questions/_shared/exam.sh
soon "echo-client gets a response from echo-front" 'kubectl -n i-echo exec echo-client -- wget -qO- -T 3 http://echo-front | grep -qi nginx'
