# Mock provider: no AWS credentials needed and nothing is created
mock_provider "aws" {}

variables {
  ami_id     = "ami-00000000000000000"
  admin_cidr = "203.0.113.10/32"
}

run "network_and_node" {
  command = plan

  assert {
    condition     = aws_vpc.main.cidr_block == "10.0.0.0/16"
    error_message = "Unexpected VPC CIDR."
  }

  assert {
    condition     = aws_vpc_security_group_ingress_rule.admin["22"].cidr_ipv4 == var.admin_cidr
    error_message = "SSH must be limited to admin_cidr."
  }
}

run "rejects_open_admin_access" {
  command = plan

  variables {
    admin_cidr = "0.0.0.0/0"
  }

  expect_failures = [var.admin_cidr]
}
