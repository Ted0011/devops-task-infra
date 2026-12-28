# devops-task-infra

Terraform, Ansible and Helm for the DevOps assessment.

- App: https://github.com/Ted0011/devops-task-app
- GitOps: https://github.com/Ted0011/devops-task-gitops

## Layout
- `terraform/aws`: VPC, subnet, security group, EC2, ECR (tested with mocks, never deployed)
- `terraform/local`: Docker network and registry
- `ansible`: K3s, Helm, Argo CD, repository access
- `helm/app`: Deployment, Service, Ingress, HPA, PodDisruptionBudget

## Requirements
Ubuntu (WSL2 with systemd works), about 10 GB RAM, Docker, Terraform 1.7+, Ansible.

## Setup

### 1. Terraform

    cd terraform/aws && terraform init && terraform validate && terraform test
    cd ../local && terraform init && terraform apply

### 2. K3s

    cd ../../ansible
    ansible-playbook -i inventory.ini k3s.yml --ask-become-pass
    export KUBECONFIG=~/.kube/devops-task.yaml

On systems using `sudo-rs`, add `-e ansible_become_exe=/usr/bin/sudo.ws`.

### 3. Argo CD
Needs a GitHub token with read-only Contents access to the infra and GitOps repos.

    read -rsp "GitHub token: " GITHUB_TOKEN && export GITHUB_TOKEN && echo
    ansible-playbook -i inventory.ini argocd.yml
    unset GITHUB_TOKEN

Then follow the GitOps repository README.

## If you fork
Change `github_user` in `ansible/argocd.yml`.
