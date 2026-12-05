# Network architecture and configuration coverage

## Addressing and routing

| Object | Configuration | Coverage |
|---|---|---|
| VPC | `10.20.0.0/16`, `eu-north-1` | `aws_vpc.lab` |
| Private subnet | `10.20.1.0/24`, `eu-north-1a` | `aws_subnet.private`; public IPv4 auto-assignment off |
| App subnet | `10.20.2.0/24`, `eu-north-1b` | `aws_subnet.app`; public IPv4 auto-assignment off |
| Private route table | Dedicated table associated with private subnet | No explicit nonlocal routes declared |
| Private NACL | Custom ACL associated with private subnet | Two explicit allow rules; unmatched traffic implicitly denied |

AWS VPC local routing makes intra-VPC routes possible; route existence does not prove that security rules, listeners or hosts permit an application exchange. Public IPv4 disabled alone is not proof of every aspect of isolation. No Internet Gateway or NAT Gateway is managed here.

## Rule direction

| Control | Direction | Destination/source | Protocol and ports |
|---|---|---|---|
| Private SG | Egress | App SG reference | TCP 443 |
| App SG | Ingress | Private SG reference | TCP 443 |
| Private NACL rule 100 | Egress | App subnet `10.20.2.0/24` | TCP 443 |
| Private NACL rule 100 | Ingress | App subnet `10.20.2.0/24` | TCP 1024–65535 |

Security Groups are stateful: permitted connection return traffic is handled through connection tracking. NACLs are stateless: the return direction needs its own allow rule. The broad ephemeral range is the recorded lab configuration, not a universal minimum for every operating system. The app subnet's effective NACL also matters to connectivity.

SG references select traffic associated with the referenced group's network interfaces; they are not CIDR aliases and do not create routes. The two SGs do not imply that any instance currently uses them.

## Terraform resource coverage

The supplied source declares 13 managed resources: one VPC, two subnets, one route table and association, two SGs, two standalone SG rules, one NACL, two NACL rules and one NACL association. Their addresses also appear in the private local state inspected for publication. No state content is published.

IAM Policy/Role, MFA, CloudTrail Event history and EC2/EICE provisioning are documented as console workstreams. The published Terraform captures the network baseline. CloudTrail Event history provides regional management-event review.

The publication copy preserves resource behavior, with formatting normalized. The known LOW description finding is retained as an explicit assessment result. The historical imported-state workflow is documented in the reproduction guide.

## References

- [AWS Security Group rules](https://docs.aws.amazon.com/vpc/latest/userguide/security-group-rules.html)
- [AWS network ACLs](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-network-acls.html)
- [AWS CloudTrail Event history](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events.html)
