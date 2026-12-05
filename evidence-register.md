# Evidence register

Dates use Europe/Riga where a local date is stated. Public records are minimized summaries, not raw console exports. The original source and private state were inspected locally on 5 December 2026; no credentials or account-specific identifiers were copied.

| ID | Claim or artifact | Provenance and strength | Public record |
|---|---|---|---|
| E-01 | VPC, subnets, private routing, SG references and NACL | Direct inspection of actual Terraform source | `terraform/`; formatting normalized only |
| E-02 | 13 Terraform-managed resource addresses | Direct inspection of private local state; a state snapshot is not a live AWS read | Sanitized address inventory in `evidence/local-verification.json` |
| E-03 | Valid configuration | Fresh local Terraform validation, locked provider; no AWS mutation | `evidence/local-verification.json` |
| E-04 | MEDIUM Flow Logs and LOW SG description findings | Fresh Trivy scan of publication source | `evidence/local-verification.json` |
| E-05 | Corrected SSH source is a single private address | Recovered actual exercise plus fresh Trivy scan | `trivy-exercises/ssh-test/main.tf` and verification JSON |
| E-06 | Unrestricted SSH triggers HIGH finding | Fresh reconstruction in a temporary local directory; not original historical evidence | Verification JSON; unsafe fixture excluded |
| E-07 | Terraform imports and historical `No changes` plan | Participant request and prior conversation summary; raw import/plan output not recovered | Narrative only; no claim of current drift-free status |
| E-08 | Free Plan and TOTP MFA setup | Participant-reported historical work | Narrative only; no MFA seed, recovery code or console image |
| E-09 | Custom IAM Policy/Role, least privilege and simulator | Participant report and historical summary | No exact JSON or simulator results recovered |
| E-10 | Temporary public TCP 443 rule, CloudTrail observation and removal | Participant report and historical summary; later cleanup summary corroborates retained SG rule | Narrative only; no invented event IDs or timestamps |
| E-11 | Ubuntu/EC2/EBS/EICE limited test | Participant's supplied details; prior conversation corroborates most milestones | README; no retained launch or SSH transcript |
| E-12 | Completed EC2/EBS/EICE/temporary SG cleanup | Separate task's dated final report of AWS Console operations and checks, 2 December 2026 | `cleanup-status.md`; underlying console images not retained here |
| E-13 | Metered EC2/EBS usage covered by credits | Cleanup follow-up reported Billing/Cost Explorer observations on 3 December 2026 | Qualitative statement only; personal credit balance excluded |
| E-14 | Current AWS verification availability | CLI reported expired session during publication | No fresh live inventory or billing claim |

## Publication treatment

Only the selected Terraform sources and provider lockfile were copied. State, backups, provider binaries, authentication files, console links containing account information and raw conversation exports were excluded. Local scan data was reduced to check IDs, severity, relative target names and counts; host paths and incidental metadata were omitted. No console screenshot was published because a reviewed, credential-free image set was not available.

Private lab CIDRs and the historical private EC2 address are retained to explain the design. These are distinct from public client IPs, which are excluded. The published verification file is a derived summary and is not represented as an untouched scanner export.

## Integrity

`SHA256SUMS.txt` covers public content files other than itself. It helps detect accidental changes; it is not an independent attestation of the underlying historical activities. The local publication check scans staged content and examines the staged diff before the first public upload.
