# Platform: ingress-nginx

Cluster ingress controller. Provisions an NLB in front of nginx.

## Files (planned)

- `application.yaml` — ArgoCD Application installing the `ingress-nginx` chart
- `values/base.yaml`, `values/{dev,staging,prod}.yaml`

## Alternative

If you prefer to terminate at ALB and skip nginx, replace this component with `aws-load-balancer-controller/` and use `Ingress` resources directly. The choice affects:

- WAF integration (ALB has native AWS WAF; nginx needs sidecar/extension)
- gRPC and websocket handling (nginx is more flexible)
- Cost (NLB + nginx pods vs. ALB-per-Ingress)

Document the decision in [../../../docs/adr/](../../../docs/adr/) when picking.
