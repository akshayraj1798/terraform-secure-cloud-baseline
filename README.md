[![Terraform CI](https://github.com/akshayraj1798/terraform-secure-cloud-baseline/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/akshayraj1798/terraform-secure-cloud-baseline/actions/workflows/terraform-ci.yml)

# Terraform Secure Cloud Baseline

Reusable Terraform modules for provisioning a hardened AWS network and private Linux compute baseline with least-privilege IAM, IMDSv2 enforcement, encrypted root volumes, and automated CI validation.

## Architecture

```mermaid
flowchart TB
    subgraph VPC["VPC (10.20.0.0/16)"]
        subgraph Pub["Public Subnet"]
            NAT["NAT Gateway"]
        end
        subgraph Priv["Private Subnets (Multi-AZ)"]
            EC2["Hardened Linux Instance (IMDSv2 + Encrypted EBS)"]
            SG["Security Group (No Direct Public SSH)"]
        end
    end
    SSM["AWS Systems Manager (Session Manager)"] --> EC2
    EC2 --> NAT
```

## Security Defaults Built In
- **No public SSH:** Instances deploy into private subnets and use AWS Systems Manager (SSM) Session Manager instead of port 22.
- **IMDSv2 required:** Metadata service enforces session tokens to block SSRF credential theft.
- **Encrypted storage:** Root EBS volumes are encrypted at rest by default.
- **Automated CI gates:** GitHub Actions runs `terraform fmt -check`, `terraform validate`, and `tfsec` on every pull request.

## Usage

```bash
terraform init
terraform plan -var-file="examples/dev/terraform.tfvars"
terraform apply -var-file="examples/dev/terraform.tfvars"
```
