**Terraform-Automation** — Jenkins + Terraform

Professional, repeatable Infrastructure-as-Code (IaC) example that provisions an AWS environment (EC2, VPC, and S3) and demonstrates a Jenkins-driven CI/CD workflow for executing Terraform.

**Quick Links**
- **Repo**: `https://github.com/Tejaswini280/-Terraform-Automation.git`
- **Primary files**: `main.tf`, `s3.tf`, `backend.tf`, `variables.tf`, `Jenkinsfile`

**Project Summary**
- **What**: Provision an EC2-based Jenkins server, VPC, and an S3 bucket (with versioning) using Terraform.
- **Why**: Provide a repeatable, version-controlled pipeline for provisioning infrastructure and demonstrate CI/CD integration with Jenkins.
- **How**: Terraform manages resources; state is stored in S3 (see `backend.tf`); Jenkins triggers Terraform lifecycle commands using the provided `Jenkinsfile`.

**Table of Contents**
- **Overview**
- **Prerequisites**
- **Quick Start**
- **Terraform Backend & State**
- **Variables & Defaults**
- **CI/CD (Jenkins)**
- **Files Overview**
- **Security & Best Practices**
- **Contributing**

**Prerequisites**
- **Local tools**: `terraform` (>= 1.0 recommended), `git`, optional `aws` CLI.
- **Credentials**: AWS credentials configured (e.g., `aws configure`) or assigned IAM role to Jenkins instance.
- **Jenkins**: A Linux Jenkins agent is recommended (the `Jenkinsfile` uses `sh`).

**Quick Start**
1. Clone the repo:
```
git clone https://github.com/Tejaswini280/-Terraform-Automation.git
cd Terraform-Automation
```
2. (Optional) Inspect or override variables in `variables.tf`.
3. Initialize Terraform (uses the S3 backend defined in `backend.tf`):
```powershell
terraform init -reconfigure
```
4. Review the plan:
```powershell
terraform plan
```
5. Apply (creates resources in your AWS account):
```powershell
terraform apply -auto-approve
```

If you run Terraform from a Linux shell (or Jenkins), use the same commands without the PowerShell wrapper.

**Terraform Backend & State**
- **Backend file**: `backend.tf` configures an S3 backend. The repo currently references S3 bucket `mydev-project-terraform-sample-batch-aws-devops-azure1-29` in `us-east-1` with key `main`.
- **Locking**: The backend uses `use_lockfile = true`. For robust locking across teams, add a DynamoDB table and `dynamodb_table` to the backend block.

**Key Variables (from `variables.tf`)**
- **`aws_region`**: default `us-east-1`.
- **`key_name`**: default `jenkins-ap-south-1` (SSH key for EC2 access).
- **`instance_type`**: default `t3.micro`.
- **`security_group`**: default `jenkins-sgroup-dec-2021`.
- **`tag_name`**: default `my-ec2-instance`.
- **`ami_id`**: default `ami-07ffb2f4d65357b42` (Ubuntu AMI — verify for your region).
- **S3 bucket**: created using `bucket_prefix` (default `my-s3bucket-`) and the `tags` map. Versioning controlled by `versioning` (bool).

Always review and customize these values for your account/region before applying.

**CI/CD (Jenkins)**
- **Pipeline**: `Jenkinsfile` defines stages `Prepare`, `terraform init`, `terraform Plan`, and `Action` (executes `terraform ${action}` with `--auto-approve`).
- **Notes**:
  - The `Jenkinsfile` uses `sh` — run on a Linux agent or convert to PowerShell steps for Windows nodes.
  - To run an `apply` stage, set `action=apply` as a pipeline parameter or environment variable.
  - Environment variables `AWS_REGION` and `AWS_DEFAULT_REGION` are set to `us-east-1` in the pipeline; adjust as needed.

Example Jenkins usage (run on a Linux agent):
```groovy
sh 'terraform init -reconfigure'
sh 'terraform plan'
sh 'terraform apply -auto-approve'
```

**Files Overview**
- **`main.tf`**: AWS provider, VPC, security group, EC2 instance, and Elastic IP.
- **`s3.tf`**: S3 bucket resource and versioning configuration.
- **`backend.tf`**: Terraform backend configuration (S3 backend defaults included).
- **`variables.tf`**: Configurable variables and defaults used by the configuration.
- **`Jenkinsfile`**: Example Jenkins pipeline to run Terraform commands from CI.

**Security & Best Practices**
- **Credentials**: Do not store AWS credentials in the repo. Use Jenkins credentials store, instance profile, or environment variables.
- **State**: Use a dedicated S3 bucket and a DynamoDB table for locking to avoid concurrent `apply` issues.
- **AMIs**: Validate `ami_id` for the chosen region — AMI IDs differ across regions.
- **Network**: The security group in `main.tf` opens ports `22` and `8080` to `0.0.0.0/0`. Restrict these ranges for production use.

**Troubleshooting**
- If `terraform init` fails, run with `-reconfigure` to force backend reconfiguration.
- If Jenkins agents cannot run `sh`, switch to a Linux agent or update the pipeline to use PowerShell commands.

**Contributing**
- Fork the repository, create a branch, and submit a pull request. Describe any infrastructure changes and the reason for them.

**License & Contact**
- Add a `LICENSE` file if you intend to open-source this project. For questions contact the repo owner: `Tejaswini280`.

---
If you'd like, I can:
- add a diagram (`architecture.png`) and a rendered Mermaid flowchart,
- create a sample `terraform.tfvars` with safe example values,
- generate a Jenkins job config or parameterized pipeline example.
Tell me which of these you'd like next.