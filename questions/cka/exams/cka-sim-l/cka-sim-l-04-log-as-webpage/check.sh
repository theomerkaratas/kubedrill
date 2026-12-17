source /questions/_shared/exam.sh
soon "writer writes /log/app.log" 'kubectl -n l-multi exec greeter -c writer -- grep -q "hello from the writer" /log/app.log'
soon "server serves it as /app.log" 'kubectl -n l-multi exec greeter -c server -- wget -qO- -T 3 http://127.0.0.1/app.log | grep -q "hello from the writer"'
