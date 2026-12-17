source /questions/_shared/exam.sh
like "Only TLSv1.3" cx-edge configmap/proxy-conf '{.data.tls\.conf}' '^ssl_protocols TLSv1.3;'
like "The Deployment was restarted" cx-edge deployment/proxy '{.spec.template.metadata.annotations}' 'restartedAt'
