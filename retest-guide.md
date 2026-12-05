# Safe local reproduction

These steps inspect local configuration. They do not require AWS credentials and do not deploy resources. Run them in a new clone of this repository, never in the original directory containing live state.

## Prerequisites

- Terraform supporting the source constraint (`>= 1.5.0`); the recorded run used 1.17.2.
- Trivy; the recorded run used 0.76.2.
- The committed lockfile pins AWS provider 6.74.0. Initialization downloads a provider if it is not already available and requires network access.

```sh
terraform -chdir=terraform fmt -check
terraform -chdir=terraform init -backend=false -input=false -lockfile=readonly
terraform -chdir=terraform validate
trivy config terraform
trivy config trivy-exercises/ssh-test
```

Initialization with `-backend=false` and validation do not apply AWS infrastructure. Validate checks source consistency, not the live account. See [HashiCorp's validation documentation](https://developer.hashicorp.com/terraform/cli/commands/validate).

The recorded scan used `--skip-check-update` with an existing cached bundle to avoid changing its check set. On a first run, allow normal Trivy check retrieval. Bundle/version differences can change the results; retain tool versions when comparing scans. Trivy can exit successfully while reporting findings, so read the report rather than relying solely on exit status.

## Expected results

| Target | Recorded expectation |
|---|---|
| Network Terraform | Validation passes; Trivy AWS-0178 MEDIUM and AWS-0124 LOW remain |
| Corrected SSH exercise | Source `10.20.1.10/32`; zero failed checks with the recorded bundle |
| Temporary before-fix fixture | Replacing only the source with `0.0.0.0/0` triggers AWS-0107 HIGH |

To inspect the historical misconfiguration safely, copy the corrected exercise into a disposable local folder and change only that CIDR for a local Trivy scan. Never initialize/apply this fixture against AWS. The publication run performed this local reconstruction and excluded the unsafe fixture from the repository. This guide deliberately provides no cloud deployment commands.

## Terraform state caution

The original lab used imports to associate existing AWS objects with Terraform resource addresses and reported a `No changes` plan. Neither the state nor the original plan output is included. A new clone therefore does not know those object identities. An apply from a new clone could create duplicate infrastructure or fail against existing names; a destroy against the original state could remove the retained network.

Do not run cloud-connected plans, imports, apply or destroy as a portfolio review step. Any future authorized live work requires the correct private state, current credentials, identity/region checks, backups kept outside Git, drift review and an explicit budget. Never upload state or saved plan files as evidence.

## Publication checks

Review staged filenames and the full staged diff. Scan staged text for credential patterns, AWS account/resource identifiers, public client IPs and host paths. Verify that `.gitignore` excludes state/backups, key files, credentials, provider downloads, raw logs and screenshots. `.gitignore` does not remove previously tracked content, and automated secret scans do not replace human review.
