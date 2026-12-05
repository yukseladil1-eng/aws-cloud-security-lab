# AWS Cloud Infrastructure Security Lab

A practical AWS network security and Infrastructure as Code assessment in **eu-north-1 (Stockholm)**. The lab combines network segmentation, Security Group references, stateless network ACLs, IAM policy simulation, CloudTrail Event history and local Trivy checks. The final scope excludes running EC2 workloads.

**Verified locally on 5 December 2026:** Terraform configuration validation passed; Trivy reproduced the unrestricted SSH finding in a temporary local fixture and found no failures in the corrected SSH exercise. The main configuration retains **one MEDIUM and one LOW finding**. No AWS resources were created or changed for this publication.

This is an educational portfolio project, not a production deployment or a penetration test. Historical console work, current source inspection and fresh local checks are distinguished in the [evidence register](evidence-register.md).

## Explore the project

| Document | What it provides |
|---|---|
| [Assessment report](final-security-assessment-report.md) | Findings, evidence, remediation and limitations |
| [Architecture](network-architecture.md) | Network design, rule direction and Terraform coverage |
| [Safe reproduction guide](retest-guide.md) | Local validation and scanning without deploying infrastructure |
| [Evidence register](evidence-register.md) | Provenance and strength of each claim |
| [Cleanup record](cleanup-status.md) | Completed EC2 cleanup and verification boundaries |
| [Turkish glossary](glossary-tr.md) | Short explanations of key English terms |

## Scope and outcomes

| Area | Work completed | Evidence boundary |
|---|---|---|
| Account security | AWS Free Plan and TOTP MFA setup | Participant-reported historical setup; authentication secrets excluded |
| VPC and subnets | `10.20.0.0/16`; private `10.20.1.0/24` in `eu-north-1a`; app `10.20.2.0/24` in `eu-north-1b`; automatic public IPv4 disabled | Current Terraform files and private local state inspected |
| Routing | Dedicated private route table and association; route-table review in the console | App route table is not explicitly managed by the supplied code |
| Security Groups | Private SG egress to app SG and app SG ingress from private SG on TCP 443 | Current source verified; no live application traffic test |
| NACL | Private subnet outbound TCP 443 and inbound TCP 1024–65535 from app subnet | Current source verified; no packet-level retest |
| IAM | Custom least-privilege Policy/Role and Policy Simulator exercise; comparison with excessive `ec2:*` permissions | Historical work reported; exact policy JSON and simulator output not recovered |
| Audit | CloudTrail Event history review of temporary public HTTPS ingress and its removal | Historical work reported; no raw event export published |
| Terraform | Imports, state inspection and a historical `No changes` plan | 13 managed resources observed in private state; fresh local validation passed; live plan not rerun |
| Trivy | Local unrestricted SSH ingress found and fixed; residual findings documented | Fresh local scans retained as sanitized summaries |

## Architecture at a glance

```mermaid
flowchart LR
  subgraph VPC["VPC 10.20.0.0/16 · eu-north-1"]
    subgraph PRIVATE["Private subnet · 10.20.1.0/24 · AZ a"]
      P["Private SG\nDedicated route table\nCustom NACL"]
    end
    subgraph APP["App subnet · 10.20.2.0/24 · AZ b"]
      A["App SG\nNo current EC2 workload"]
    end
    P -->|"Configured SG references · TCP 443"| A
    A -.->|"NACL return range · TCP 1024–65535"| P
  end
  T["Terraform source"] -.->|"Configuration coverage"| VPC
  S["Local Trivy scan"] -.-> T
```

Arrows describe configured permissions, not observed connectivity. Security Groups are attached to network interfaces, not to subnets; their placement in this diagram indicates intended workload location. No Internet Gateway, NAT Gateway, EC2, EBS or EICE resource is declared in the published Terraform.

## Security findings

| Finding | Severity | Result |
|---|---|---|
| AWS-0107 — unrestricted SSH ingress | HIGH | Fixed in the local exercise: `0.0.0.0/0` replaced with `10.20.1.10/32`; fresh local reproduction confirmed detection and correction |
| AWS-0178 — VPC Flow Logs missing | MEDIUM | Open; deferred under the €0 out-of-pocket constraint; visibility gap remains |
| AWS-0124 — missing SG rule description | LOW | Open on private-to-app HTTPS egress; documented for future remediation |
| Temporary public HTTPS ingress | Lab-assessed MEDIUM | Historical controlled misconfiguration removed; not evidence of an Internet-reachable service |
| Excessive `ec2:*` permissions | Lab-assessed HIGH if used operationally | Simulation exercise; no claim that this policy was deployed or exploited |

## Optional EC2 Deployment (Limited Test)

The participant's recorded test used **Canonical Ubuntu Server 24.04 LTS**, **t3.micro**, **8 GiB gp3 EBS**, private address **10.20.2.34**, **no public IPv4**, and the existing VPC/app subnet and Security Group. The instance was started and stopped, reached **3/3 health checks**, and an **EC2 Instance Connect Endpoint (EICE)** reached **Available**. Temporary SSH rules were configured for EICE.

**A successful SSH session, instance-level IAM Role test and real inter-subnet connectivity tests were NOT performed.** Health checks and endpoint readiness do not establish any of these results. The historical AMI ID is intentionally not reproduced or guessed.

The separate cleanup task recorded completion on **2 December 2026**: EC2 terminated; root EBS deleted; EICE and its temporary SG deleted; EICE SSH ingress removed; original TCP 443 rule preserved. Its checks found no remaining EBS volumes, owned snapshots, Elastic IPs, ENIs, NAT Gateways or load balancers in the inspected region. This publication reviewed that record; it did not independently repeat those live checks. See [cleanup status](cleanup-status.md).

## Safe review and cost boundaries

Start with the [local-only reproduction guide](retest-guide.md). **Do not run `terraform apply`, `destroy`, import or a cloud-connected plan merely to review this repository.** Import changes local state; apply/destroy can change infrastructure. A fresh clone has no state and is not connected to the existing lab.

The original state, backups, `.terraform` directory, credentials, SSH keys, account identifiers, public client IPs and console screenshots are excluded. The provider lockfile is retained because it records dependency versions and checksums, not credentials.

The €0 goal means no out-of-pocket spending; it does not mean no metered usage. The limited EC2 test consumed credits according to the historical cleanup record. Free Plan eligibility and credits are account-specific and time-limited. Stopped EC2 instances can retain billable EBS storage. Flow Logs were not enabled for this lab; they remain a recommended production control with destination and ingestion costs to assess. No account upgrade or paid resource is required by the local checks. See [AWS Free Tier guidance](https://aws.amazon.com/free/free-tier-faqs/).

## Repository layout

```text
terraform/                         Reviewed network configuration and provider lockfile
trivy-exercises/ssh-test/main.tf    Corrected local SSH scanning exercise
evidence/                          Sanitized local verification summaries
final-security-assessment-report.md
network-architecture.md
retest-guide.md
evidence-register.md
cleanup-status.md
glossary-tr.md
```

Outstanding work is deliberately visible: Flow Logs, the SG rule description, recovery of original IAM/CloudTrail artifacts and a future fresh AWS drift/cleanup review. Live workload testing remains outside the final scope.
