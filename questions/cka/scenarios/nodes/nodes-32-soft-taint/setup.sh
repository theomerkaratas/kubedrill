source /questions/_shared/exam.sh
kubectl taint node cka-worker kubedrill.io/noisy-32- 2>/dev/null || true
