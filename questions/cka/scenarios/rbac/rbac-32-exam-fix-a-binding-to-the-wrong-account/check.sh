source /questions/_shared/exam.sh
soon "notifier can list Events" 'kubectl auth can-i list events -n rx-bot --as=system:serviceaccount:rx-bot:notifier'
