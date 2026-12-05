# Final Security Assessment Report

**Review date:** 5 December 2026. **Environment:** educational AWS lab, eu-north-1. **Final scope:** infrastructure configuration and security assessment without running EC2 workloads.

## Executive assessment

The lab demonstrates scoped network permissions, Terraform adoption of existing resources, configuration review, local misconfiguration detection and remediation documentation. Fresh local checks confirmed valid Terraform and the expected residual findings. It does not establish production readiness, live network reachability or comprehensive account security.

Evidence consists of current source files, a private state inventory, fresh local scanner summaries, participant-reported historical exercises and a separately recorded console cleanup. Historical claims without retained raw artifacts are labeled accordingly. No percentage-complete score is used.

## Method

1. Read the actual network Terraform files and corrected SSH exercise; compare them with the requested scope.
2. Inspect only the necessary private state fields to establish managed resource coverage; exclude all state from publication.
3. Validate the publication copy with Terraform 1.17.2 and the locked AWS provider 6.74.0.
4. Scan network and SSH exercise directories using Trivy 0.76.2 with cached checks. Create a temporary local before-fix fixture solely for a scanner regression check; never deploy it.
5. Review the historical cleanup task and distinguish its dated results from current live verification.
6. Audit publication files and Git staging for secrets, identifiers and accidental source artifacts.

## F-01 — Unrestricted SSH in local IaC exercise

**Scanner ID/severity:** AWS-0107 / HIGH. **Status:** corrected locally.

The historical exercise deliberately allowed TCP 22 from `0.0.0.0/0`. The recovered file limits it to `10.20.1.10/32`. If deployed to reachable infrastructure, the broad rule could expose SSH to untrusted sources; the lab does not claim that such infrastructure was deployed.

**Remediation:** replace the universal source with the intended single private lab address. This is a scanner exercise, not a complete SSH authentication or management-network design.

**Retest:** a newly reconstructed temporary copy with the universal source triggered AWS-0107; the recovered corrected file produced zero failed checks. See [local verification](evidence/local-verification.json). The before-fix test is explicitly a fresh reconstruction, not recovered historical output. No SSH login was tested.

## F-02 — VPC Flow Logs missing

**Scanner ID/severity:** AWS-0178 / MEDIUM. **Status:** open, deferred for budget.

Trivy detects no Flow Log resource for the VPC in the supplied configuration. The participant also reports leaving Flow Logs disabled under a €0 out-of-pocket constraint. Missing flow records reduce visibility into allowed/rejected network traffic. CloudTrail management events do not replace this traffic metadata.

**Recommended remediation:** after separately approving a budget, choose a destination, retention period and appropriate traffic filter, restrict delivery permissions and validate delivery. Evaluate log ingestion, storage and related costs before enabling anything. No Flow Log resources were added or enabled for publication.

**Evidence/limit:** fresh source scan; no new API assertion about current live Flow Logs. This is an accepted educational limitation, not a claim that the residual risk is removed.

## F-03 — SG egress rule lacks a description

**Scanner ID/severity:** AWS-0124 / LOW. **Status:** open.

`aws_vpc_security_group_egress_rule.private_to_app_https` omits `description`; the app ingress rule already has one. This reduces maintainability and the clarity of access-review decisions but does not expand the rule's packet permissions.

**Recommended remediation:** add a purpose-specific description such as `HTTPS to app instances`, review the resulting plan against the correct private state, and document the authorized change. The repository intentionally preserves the observed open finding instead of silently claiming it was fixed in AWS.

## F-04 — Temporary public HTTPS ingress

**Severity:** MEDIUM, qualitative lab assessment. **Status:** historically removed; raw event export not recovered.

The participant reports deliberately adding TCP 443 ingress from `0.0.0.0/0`, reviewing the change in CloudTrail Event history and removing it. The published app ingress uses the private SG reference instead; the cleanup task separately reported preserving only this original HTTPS ingress after removing EICE SSH access.

**Risk/remediation:** unnecessary broad ingress should be narrowed to the intended trust boundary. A broad SG rule alone is not proof of public reachability: routes, addresses, NACLs and a listening service are separate conditions. No exploitation or actual HTTPS exchange is claimed.

## F-05 — Excessive IAM permissions simulation

**Severity:** HIGH if used operationally; this is a qualitative assessment, not a scanner result. **Status:** simulation exercise documented; deployed effective permissions unverified.

Historical work included a custom least-privilege Policy/Role, Policy Simulator use and an excessive `ec2:*` comparison. Broad action access can permit unintended operations when combined with permissive resources and effective account controls.

**Remediation principle:** scope actions, resources and conditions to the workload requirement; test both expected allows and expected denies. A policy simulation is not an instance-level Role test or proof of effective permissions in every request context. No exact policy document or allow/deny matrix was recovered, so none is invented here.

## Optional EC2 test and cleanup

See the [README limited-test section](README.md#optional-ec2-deployment-limited-test) and [cleanup record](cleanup-status.md). The limited deployment reached health checks and EICE readiness. Successful SSH, instance IAM testing and live inter-subnet testing were not performed. Those omissions remain explicit and are not replaced by Terraform validation results.

## Residual limitations and next work

- The historical Terraform `No changes` plan was reported but its raw output was not recovered. A fresh cloud-connected plan was not run; expired CLI authentication prevented a current account read.
- Source validation checks configuration consistency, not live drift, security completeness or application reachability.
- Trivy uses cached checks for the recorded repeatable local run; future scanner versions or bundles may produce different results.
- IAM/MFA setup and CloudTrail exercises need redacted primary artifacts for stronger independent verification.
- App subnet route-table and NACL details are not fully represented by the supplied Terraform.
- Account-wide billing, every AWS region, all services and changes after the recorded cleanup are outside the verified cleanup boundary.
- No production compliance, exploitability, incident response readiness or complete detection coverage is claimed.

## References

- [CloudTrail Event history scope and retention](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events.html)
- [VPC Flow Logs](https://docs.aws.amazon.com/vpc/latest/userguide/flow-logs.html)
- [Terraform validation scope](https://developer.hashicorp.com/terraform/cli/commands/validate)
- [AWS Free Tier FAQs](https://aws.amazon.com/free/free-tier-faqs/)
