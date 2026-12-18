source /questions/_shared/exam.sh
run "Base image is alpine:3.20" 'grep -qE "^FROM +alpine:3\.20$" /course/ckad/dockerfile/Dockerfile'
run "APP_ENV is production" 'grep -qE "^ENV +APP_ENV[ =]\"?production\"?$" /course/ckad/dockerfile/Dockerfile'
run "WORKDIR is /app" 'grep -qE "^WORKDIR +/app$" /course/ckad/dockerfile/Dockerfile'
run "User app with UID 10001 is created" 'grep -qE "^RUN .*adduser.*10001.*app|^RUN .*adduser.*app.*10001" /course/ckad/dockerfile/Dockerfile'
run "USER is 10001" 'grep -qE "^USER +10001$" /course/ckad/dockerfile/Dockerfile'
run "Port 8080 is exposed" 'grep -qE "^EXPOSE +8080$" /course/ckad/dockerfile/Dockerfile'
run "ENTRYPOINT is /bin/echo" 'grep -qE "^ENTRYPOINT +\[ *\"/bin/echo\" *\]$" /course/ckad/dockerfile/Dockerfile'
run "CMD is hello" 'grep -qE "^CMD +\[ *\"hello\" *\]$" /course/ckad/dockerfile/Dockerfile'
