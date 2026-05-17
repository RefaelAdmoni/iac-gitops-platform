# Platform: cert-manager

Issues and renews TLS certificates for Ingress resources.

## Files (planned)

- `application.yaml` — ArgoCD Application installing the `cert-manager` chart
- `cluster-issuer.yaml` — `ClusterIssuer` for Let's Encrypt (HTTP-01 or DNS-01 via Route53) or ACM Private CA
- `values/base.yaml`, `values/{dev,staging,prod}.yaml`

## Notes

- DNS-01 via Route53 requires IRSA — see [../../../terraform/modules/irsa/](../../../terraform/modules/irsa/).
- `dev` typically uses Let's Encrypt staging to avoid rate limits.
