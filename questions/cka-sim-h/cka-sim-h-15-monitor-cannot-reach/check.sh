source /questions/_shared/exam.sh
eq "The Service listens on port 80" h-orchid svc/orchid-svc '{.spec.ports[0].port}' 80
soon "orchid-probe reaches the app" 'kubectl -n h-orchid exec orchid-probe -- wget -q -T 3 -O /dev/null http://orchid-svc'
