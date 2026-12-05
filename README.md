# AWS Cloud Infrastructure Security Lab

A hands-on AWS security project covering **network segmentation, least-privilege access, infrastructure auditing and configuration remediation** in **eu-north-1 (Stockholm)**. Existing cloud resources were brought under Terraform management, assessed with Trivy and documented through a structured security review.

The project follows a **€0 out-of-pocket learning budget**, with an EC2-free network baseline and a separately documented, completed EC2 provisioning exercise.

## Project highlights

- Designed a VPC with two subnets across Availability Zones and disabled automatic public IPv4 assignment.
- Configured TCP 443 access through Security Group references and a custom stateless NACL with explicit return-traffic rules.
- Practiced custom IAM Policy/Role creation, least privilege and policy simulation.
- Investigated a controlled public HTTPS rule through CloudTrail Event history and removed the temporary rule.
- Imported existing infrastructure into Terraform, inspected state and reviewed a historical **`No changes`** plan.
- Detected and corrected **AWS-0107 HIGH** unrestricted SSH ingress in a local IaC exercise.
- Documented remaining Flow Logs and SG-description findings with remediation guidance.
- Provisioned a private Ubuntu EC2 test instance and EICE endpoint, then completed resource cleanup.

## Verified results

**Local verification: 5 December 2026.** Terraform validation passed with **0 errors and 0 warnings**. Trivy confirmed the corrected SSH exercise has **0 failed checks**; a temporary local reconstruction reproduced the HIGH finding. The network configuration retains **one MEDIUM and one LOW finding**, documented below.

| Workstream | Delivered result | Evidence |
|---|---|---|
| Account security | AWS Free Plan and TOTP MFA setup | Historical lab record |
| Network design | VPC `10.20.0.0/16`; private subnet `10.20.1.0/24`; app subnet `10.20.2.0/24` | Reviewed Terraform source and private state inventory |
| Routing and filtering | Private route table, SG references on TCP 443 and private-subnet NACL | Reviewed Terraform configuration |
| IAM | Custom least-privilege Policy/Role and `ec2:*` comparison in Policy Simulator | Historical lab narrative |
| Auditing | CloudTrail Event history review of temporary public HTTPS ingress and removal | Historical lab narrative |
| Infrastructure as Code | Imports, state review and historical `No changes` plan | Historical record plus 13 managed resource addresses in local state |
| Security scanning | SSH restriction verified; residual findings classified | Fresh local Trivy summaries |
| Resource lifecycle | Private EC2/EICE provisioning followed by cleanup | Recorded deployment details and dated cleanup task |

## Architecture

```mermaid
flowchart LR
  subgraph VPC["VPC 10.20.0.0/16 · eu-north-1"]
    subgraph PRIVATE["Private subnet · 10.20.1.0/24 · AZ a"]
      P["Private SG<br/>Dedicated route table<br/>Custom NACL"]
    end
    subgraph APP["App subnet · 10.20.2.0/24 · AZ b"]
      A["App SG<br/>EC2-free final baseline"]
    end
    P -->|"SG references · TCP 443"| A
    A -.->|"NACL return range · TCP 1024–65535"| P
  end
  T["Terraform source"] -.->|"Configuration"| VPC
  S["Local Trivy assessment"] -.-> T
```

Arrows represent configured permissions. Security Groups apply to network interfaces; diagram placement shows intended workload location. The [architecture guide](network-architecture.md) explains the rule directions and Terraform resource coverage.

## Security assessment

| Finding | Severity | Outcome |
|---|---|---|
| AWS-0107 — unrestricted SSH ingress | HIGH | **Corrected:** source narrowed from `0.0.0.0/0` to `10.20.1.10/32`; fresh local retest passed |
| AWS-0178 — VPC Flow Logs missing | MEDIUM | **Open:** deferred under the learning budget; logging recommendation documented |
| AWS-0124 — missing SG rule description | LOW | **Open:** private-to-app HTTPS egress rule; description improvement documented |
| Temporary public HTTPS ingress | Lab-assessed MEDIUM | **Removed:** retained app ingress references the private SG |
| Excessive `ec2:*` permissions | Lab-assessed HIGH for operational use | **Evaluated through simulation:** compared with least-privilege policy design |

## Optional EC2 Deployment (Limited Test)

This provisioning and lifecycle exercise used **Canonical Ubuntu Server 24.04 LTS**, a **t3.micro** instance and **8 GiB gp3 EBS** in the existing VPC/app subnet. The instance used private address **10.20.2.34** with **public IPv4 disabled** and the existing application Security Group.

Recorded milestones include instance start/stop operations, **3/3 health checks**, an **EC2 Instance Connect Endpoint (EICE)** in **Available** state and temporary EICE SSH rules. The exercise demonstrates private-instance provisioning, management-path preparation and resource lifecycle control.

The separate cleanup task recorded completion on **2 December 2026**: EC2 terminated; root EBS deleted; EICE and its temporary SG deleted; temporary SSH ingress removed; original TCP 443 access preserved. VPC, subnet, routing and security-baseline work remained intact. The cleanup baseline and preserved network/IAM resources were re-verified in the AWS Console on **5 December 2026**. See the [dated cleanup record](cleanup-status.md).

## Project documentation

| Document | Contents |
|---|---|
| [Final Security Assessment Report](final-security-assessment-report.md) | Findings, evidence, risk interpretation, remediation and retests |
| [Network architecture](network-architecture.md) | Addressing, routing, SG references and NACL design |
| [Safe reproduction guide](retest-guide.md) | Local Terraform validation and Trivy assessment |
| [Evidence register](evidence-register.md) | Sources and verification provenance |
| [Cleanup record](cleanup-status.md) | Resource removal and budget context |
| [Turkish terminology guide](glossary-tr.md) | Short explanations of key English terms |

## Review safely

Use the [local reproduction guide](retest-guide.md) to inspect and scan the configuration. **Do not run `terraform apply` or `destroy` as a portfolio review step.** The published source is a configuration record; the original resource state stays private. A fresh clone should be reviewed as local code.

The repository contains selected source files, a provider lockfile and sanitized evidence summaries. State/backups, provider downloads, credentials, SSH keys, account identifiers, public client IPs and console screenshots are excluded.

The €0 goal refers to out-of-pocket spending. The EC2 exercise used AWS credits for metered compute/storage according to the historical cleanup record. Free Plan eligibility and credits are account-specific and time-limited. Assess ingestion, storage and retention costs before enabling Flow Logs. See [AWS Free Tier guidance](https://aws.amazon.com/free/free-tier-faqs/).

## Repository structure

```text
terraform/                         Network source and provider lockfile
trivy-exercises/ssh-test/main.tf    Corrected local SSH exercise
evidence/                          Sanitized verification and publication checks
final-security-assessment-report.md
network-architecture.md
retest-guide.md
evidence-register.md
cleanup-status.md
glossary-tr.md
```

**Tools:** AWS Console, IAM Policy Simulator, CloudTrail Event history, Terraform and Trivy. This educational project demonstrates cloud configuration review, controlled misconfiguration analysis, remediation verification and responsible resource cleanup.
