resource "kubectl_manifest" "namespace" {
  depends_on = [aws_eks_cluster.cluster]
  yaml_body  = <<YAML
apiVersion: v1
kind: Namespace
metadata:
  name: nginx
  namespace: nginx
  annotations:
    nginx.ingress.kubernetes.io/rewrite-target: /
    azure/frontdoor: enabled
spec:
  rules:
  - http:
      paths:
      - path: /testpath
        pathType: "Prefix"
        backend:
          serviceName: test
          servicePort: 80
YAML
}
