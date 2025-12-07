terraform {
  backend "s3" {
    bucket = "mydev-project-terraform-sample-batch-aws-devops-azure1-29"
    key = "main"
    region = "us-east-1"
    use_lockfile = true
  }
}
