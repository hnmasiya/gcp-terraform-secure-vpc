# GCP Secure Multi-Tier VPC Deployment

**Cloud Security · Terraform · Infrastructure as Code**

Terraform IaC configuration for a Google Cloud Platform VPC with isolated Application and Database subnets, no public IP assignments, and outbound Cloud NAT routing.

### Recruiter Quick View

- **Cloud:** Google Cloud Platform (GCP)
- **IaC:** Terraform
- **Focus:** VPC segmentation, IAM/security controls and infrastructure hardening
- **Architecture:** isolated application/database tiers with controlled outbound access
- **Evidence boundary:** architecture/methodology companion project; not presented as deployed production infrastructure

> **Portfolio note:** This remains a focused standalone IaC companion repository. The authoritative recruiter-facing portfolio is [hnmasiya/cybersecurity-portfolio](https://github.com/hnmasiya/cybersecurity-portfolio), where the broader GCP security architecture and landing-zone work is maintained under `Cloud-Security/GCP-Landing-Zone-Lab/`.

## Scope

This repository demonstrates the original secure-VPC design. The main portfolio provides the broader security context, evidence classification and current deployment status.

## Security Design

```text
GCP VPC
├── Application Subnet
├── Database Subnet
├── No Public IP Assignments
└── Cloud NAT → Controlled Outbound Access
```

The design emphasizes network segmentation and reduction of unnecessary public exposure.

## Skills Demonstrated

- Terraform infrastructure as code
- GCP networking
- VPC architecture
- Subnet segmentation
- IAM/security controls
- Cloud security design
- Infrastructure hardening

## Evidence Boundary

The standalone repository should not be interpreted as proof of a deployed production GCP environment unless deployment evidence is explicitly added. The main portfolio currently classifies the landing-zone work as architecture/methodology rather than deployed infrastructure.

## Author

**Hazvinei Nomatter Masiya**

Cybersecurity · Cloud Security · Infrastructure Security

[Main cybersecurity portfolio](https://github.com/hnmasiya/cybersecurity-portfolio) · [GitHub profile](https://github.com/hnmasiya)

## Lab write-up

**What I tested:** a Terraform design for a three-subnet network (load balancer, application, database) with Cloud NAT for the application subnet.

**What I found:** this is a design, not a deployed environment. `security.tf` adds tier-to-tier firewall rules, logged denial of other inbound traffic and a least-privilege application service account.

**What I'd fix next:** run `terraform validate` and `terraform plan` against a test project and add the output. This has not been done yet.
