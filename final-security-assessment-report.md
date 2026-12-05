# Final Security Assessment Report

**Review date:** 5 December 2026. **Environment:** educational AWS lab, eu-north-1. **Assessment scope:** network configuration, IAM policy simulation, management-event review, Terraform adoption and local IaC scanning.

## Executive assessment

The project established a segmented AWS network, expressed its baseline as Terraform and assessed configuration risks with Trivy. A local unrestricted SSH exercise was corrected and retested. Two residual findings remain visible: missing VPC Flow Logs (MEDIUM) and a missing SG rule description (LOW). A private EC2 provisioning exercise concluded with documented resource cleanup.

The assessment combines current source inspection, private state inventory, fresh local checks and historical lab records. The [evidence register](evidence-register.md) identifies the source of each result.

## Assessment method

1. Inspect the network Terraform files and corrected SSH exercise.
2. Inventory managed resource addresses from private local state.
3. Validate source with Terraform 1.17.2 and AWS provider 6.74.0.
4. Scan both configurations with Trivy 0.76.2 using the existing check bundle.
5. Reconstruct the unrestricted SSH rule in a temporary local fixture and compare scanner results.
6. Review recorded cleanup outcomes and audit publication content for sensitive information.

## F-01 — Unrestricted SSH in local IaC exercise

**AWS-0107 / HIGH — corrected.**

The exercise originally permitted TCP 22 from `0.0.0.0/0`. The recovered corrected file uses `10.20.1.10/32`, limiting the declared source to the intended private lab address.

**Risk:** if used with reachable infrastructure, universal SSH ingress broadens exposure to untrusted sources.

**Remediation:** replace the universal CIDR with the intended management source.

**Retest:** a fresh temporary local reconstruction triggered AWS-0107 HIGH. The corrected file produced zero failed checks. See [verification results](evidence/local-verification.json). The reconstruction is labeled as a new local scanner test, and the published exercise contains the corrected rule.

## F-02 — VPC Flow Logs missing

**AWS-0178 / MEDIUM — open, budget-deferred.**

The source scan identified missing VPC Flow Logs. The historical lab decision deferred activation under a €0 out-of-pocket learning budget.

**Risk:** reduced visibility into accepted/rejected network flows. CloudTrail provides management-event context, while Flow Logs address traffic metadata.

**Recommended remediation:** evaluate an appropriate destination, retention period and traffic filter; scope delivery permissions and validate log delivery after separate budget approval. Flow Log ingestion and storage costs should be considered before activation.

**Evidence:** fresh Trivy source scan and recorded lab budget decision. The finding remains an explicit residual risk.

## F-03 — SG egress rule description

**AWS-0124 / LOW — open.**

`aws_vpc_security_group_egress_rule.private_to_app_https` omits a description. The corresponding app ingress rule has a purpose-specific description.

**Risk:** reduced clarity during maintenance and access review; packet permissions remain governed by the explicit TCP 443 rule and SG reference.

**Recommended remediation:** add a description such as `HTTPS to app instances`, review the plan against the correct private state and record the authorized update.

**Evidence:** current source and fresh Trivy result.

## F-04 — Controlled public HTTPS ingress

**Lab-assessed MEDIUM — removed.**

The recorded exercise added TCP 443 ingress from `0.0.0.0/0`, reviewed the management event in CloudTrail Event history and removed the temporary rule. The retained app ingress references the private SG. The later cleanup task also recorded preserving this original HTTPS access.

**Security lesson:** narrow ingress to the intended trust boundary and retain change/audit context. Effective reachability is evaluated through the combination of routing, addresses, NACLs, SGs and application listeners.

**Evidence:** historical lab narrative, reviewed current source and dated cleanup record.

## F-05 — Excessive IAM action permissions

**Lab-assessed HIGH for operational use — simulation exercise.**

The lab practiced a custom least-privilege Policy/Role and compared scoped access with excessive `ec2:*` actions in IAM Policy Simulator.

**Security lesson:** select only the required actions, scope resources and conditions, and review both expected allows and expected denies. Policy simulation evaluates the modeled request context; effective operational authorization also depends on the surrounding IAM controls.

**Evidence:** historical lab narrative.

## Infrastructure and lifecycle outcomes

The Terraform baseline covers 13 managed network resources. Local configuration validation completed with zero errors and warnings. Historical imports, state review and a `No changes` plan are recorded in the lab history.

The [EC2 provisioning exercise](README.md#optional-ec2-deployment-limited-test) reached 3/3 health checks and EICE Available status. The [cleanup record](cleanup-status.md) documents termination, disk removal, endpoint removal and restoration of the original SG baseline.

## Interpretation and follow-up

Results are tied to their stated source and observation date. Terraform validation evaluates source consistency; Trivy evaluates configuration patterns using its check bundle. The recorded `No changes` result belongs to the historical imported-state workflow. The cleanup record applies to the resources and region reviewed at that time.

Priority follow-up items are budgeted Flow Logs activation and the SG rule description improvement. Future live changes should use the correct private state, current account context and a reviewed plan.

## References

- [CloudTrail Event history](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events.html)
- [VPC Flow Logs and pricing considerations](https://docs.aws.amazon.com/vpc/latest/userguide/flow-logs.html)
- [Terraform validation](https://developer.hashicorp.com/terraform/cli/commands/validate)
- [AWS Free Tier FAQs](https://aws.amazon.com/free/free-tier-faqs/)
