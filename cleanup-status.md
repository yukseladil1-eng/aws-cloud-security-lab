# EC2 cleanup status

**Status: completed according to the separate AWS Console cleanup task dated 2 December 2026.** The record was reviewed on 5 December 2026. A fresh AWS CLI read on publication day could not authenticate because the existing session had expired; current live cleanup and billing were not independently reverified.

| Resource/check | Recorded result |
|---|---|
| `cloud-security-app` EC2 | Terminated |
| Root EBS | 8 GiB; Delete on termination was enabled; disk automatically deleted |
| EBS volumes / owned snapshots | 0 / 0 in the inspected region |
| `cloud-security-eice` | Deleted; endpoint list empty |
| `cloud-security-eice-sg` | Deleted |
| EICE SSH TCP 22 ingress on app SG | Removed |
| Original HTTPS TCP 443 from private SG | Preserved |
| Elastic IPs / ENIs / NAT Gateways / load balancers | No remaining entries in the inspected region |
| VPC, two subnets, route tables, NACL and original SGs | Preserved |
| IAM and local Terraform/Trivy work | Not modified by cleanup |

The cleanup task also reported Free Plan and no payable balance at its observation. A later follow-up attributed metered usage to EC2 runtime and gp3 storage, covered by credits. Account balances, account IDs, resource IDs and personalized console links are omitted from this public record.

## Cost interpretation

Stopping an instance is not equivalent to deleting its retained storage. The recorded cleanup included both termination and verification of disk removal. Billing estimates can lag usage. This dated regional record is not a perpetual €0 guarantee or an audit of every service and region.

No resources were created, started, terminated or deleted during repository preparation. No account upgrade was performed.

## Future read-only check

With a valid authorized AWS session, select Stockholm and review EC2 instances, EBS volumes, owned snapshots, Instance Connect Endpoints, temporary SGs/SSH rules, Elastic IPs, ENIs, NAT Gateways and load balancers. Verify resource ownership before considering any cleanup. Review Billing and Free Plan status separately; preserve the underlying lab network and IAM work. Never use a broad `terraform destroy` to clean this lab.
