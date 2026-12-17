source /questions/_shared/exam.sh
soon "robots.txt is in place" 'kubectl -n vx-web exec site -- grep -q Disallow /usr/share/nginx/html/robots.txt'
soon "index.html is still there" 'kubectl -n vx-web exec site -- test -f /usr/share/nginx/html/index.html'
