# EC2 cleanup status

**Status: completed according to the separate AWS Console cleanup task dated 2 December 2026.** The dated record was reviewed on 5 December 2026. It documents the AWS Console checks and outcomes below.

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

## Live re-verification — 5 December 2026

An authorized AWS Console session was refreshed and inspected in **eu-north-1 (Stockholm)**. The following observations are new live checks, separate from the 2 December termination record.

| Check | Live observation |
|---|---|
| EC2 instances | No instances in this region; the old terminated row is no longer listed |
| EBS volumes / owned snapshots | 0 / 0 |
| VPC/EICE endpoints | No endpoints found |
| Temporary EICE SG | Absent from the complete SG list |
| Application SG inbound | Exactly one rule: TCP 443 from the original private SG; no SSH rule |
| Elastic IPs / ENIs / NAT Gateways / load balancers | Empty regional lists |
| Lab public IPv4 | No instance, ENI or Elastic IP remains to hold a lab address |
| Lab VPC | Available, `10.20.0.0/16` |
| Two lab subnets | Available, `10.20.1.0/24` and `10.20.2.0/24`; public IPv4 auto-assignment disabled |
| Routing / NACL / original SGs | Lab main and private route tables, private NACL, default lab NACL and both original SGs present |
| IAM | `CloudSecurityNetworkAuditorRole` present with `CloudSecurityNetworkReadOnly` attached |
| Billing | Free Plan and zero payable balance shown; usage remains covered by credits |

No cleanup mutation was needed or performed. The original Terraform sources, state and provider files were preserved. Current source files match the original lab files after whitespace normalization.

This is a point-in-time review of the named resource categories in Stockholm, not an all-services or all-regions cost guarantee. Current account-specific credit amounts and identifiers are deliberately excluded from this public evidence. Billing estimates can update after earlier usage.

## Cost interpretation

Stopping an instance is not equivalent to deleting its retained storage. The recorded cleanup included both termination and verification of disk removal. Billing estimates can lag usage. This record applies to the inspected Stockholm resources at the stated observation date.

Repository preparation used local configuration validation and scanning.

## Future read-only check

With a valid authorized AWS session, select Stockholm and review EC2 instances, EBS volumes, owned snapshots, Instance Connect Endpoints, temporary SGs/SSH rules, Elastic IPs, ENIs, NAT Gateways and load balancers. Verify resource ownership before considering any cleanup. Review Billing and Free Plan status separately; preserve the underlying lab network and IAM work. Never use a broad `terraform destroy` to clean this lab.
