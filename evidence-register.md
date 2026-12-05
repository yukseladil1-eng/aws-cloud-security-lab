# Evidence register

**Publication review:** 5 December 2026, Europe/Riga. Evidence is organized by provenance: current source inspection, fresh local checks and historical lab records. Public artifacts contain minimized summaries suitable for portfolio review.

| ID | Work or result | Evidence source | Published artifact |
|---|---|---|---|
| E-01 | VPC, subnet, private routing, SG references and NACL configuration | Direct inspection of actual Terraform source | `terraform/`; formatting normalized |
| E-02 | 13 Terraform-managed resource addresses | Direct inspection of private state snapshot | Address-only inventory in verification JSON |
| E-03 | Valid configuration, zero errors/warnings | Fresh local Terraform validation with locked provider | `evidence/local-verification.json` |
| E-04 | MEDIUM Flow Logs and LOW SG-description findings | Fresh Trivy scan | Verification JSON |
| E-05 | Corrected SSH source and zero failed checks | Actual exercise source and fresh local scan | `trivy-exercises/ssh-test/main.tf` and verification JSON |
| E-06 | HIGH unrestricted SSH detection | Fresh temporary local reconstruction | Verification JSON; corrected source published |
| E-07 | Terraform imports and historical `No changes` plan | Historical lab narrative | README and assessment report |
| E-08 | Free Plan and TOTP MFA setup | Historical participant record | README scope table |
| E-09 | IAM least-privilege Policy/Role and simulation | Historical lab narrative | Assessment report |
| E-10 | Temporary public HTTPS ingress and CloudTrail review | Historical lab narrative; retained rule corroborated by cleanup report | Assessment report |
| E-11 | Ubuntu EC2, EBS and EICE provisioning milestones | Recorded participant details and prior lab summary | README EC2 section |
| E-12 | Completed resource cleanup | Separate AWS Console cleanup task, 2 December 2026 | `cleanup-status.md` |
| E-13 | EC2/EBS metered usage covered by credits | Cleanup follow-up, 3 December 2026 | Qualitative budget context |
| E-14 | Cleanup inventory, retained network/IAM and Free Plan | Live authorized AWS Console inspection, 5 December 2026 | Live re-verification section in `cleanup-status.md` |

## Evidence handling

Selected Terraform sources and the provider lockfile were copied for publication. The original state, backups, provider binaries, authentication files and account-specific console links remain outside the repository. Scan summaries retain check IDs, severity, relative filenames and counts while omitting personal host paths and incidental metadata.

Private lab CIDRs and the historical private EC2 address explain the architecture. Public client IPs and account identifiers are excluded. Historical narrative records and fresh local output are labeled separately so readers can trace each result to its source.

## Integrity and publication review

`SHA256SUMS.txt` covers public content files other than itself. The manifest supports content-integrity comparison. Publication checks include secret scanning, identifier/privacy pattern review, staged-file comparison, staged diff inspection and relative-link validation. The verification JSON is a sanitized derived summary of actual local tool results.
