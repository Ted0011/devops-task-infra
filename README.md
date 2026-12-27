# devops-task-infra

Infrastructure for the DevOps assessment.

- App: https://github.com/Ted0011/devops-task-app
- GitOps: https://github.com/Ted0011/devops-task-gitops

## Layout
- `terraform/aws`: VPC, subnet, security group, EC2 and ECR
- `terraform/local`: Docker network and local registry
- Ansible and Helm: in progress

## AWS code (tested with mocks, never deployed)
I used no AWS account, to keep the task free.

    cd terraform/aws
    terraform init
    terraform validate
    terraform test

## Local resources
Requires Docker and Terraform.

    cd terraform/local
    terraform init
    terraform apply
    curl http://localhost:5000/v2/
