variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "name" {
  type    = string
  default = "devops-task"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "instance_type" {
  type    = string
  default = "m7i-flex.large"
}

variable "ami_id" {
  type        = string
  description = "Ubuntu AMI ID for the chosen region"
}

variable "admin_cidr" {
  type        = string
  description = "Your public IP in CIDR form, for SSH and the Kubernetes API"

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && var.admin_cidr != "0.0.0.0/0"
    error_message = "admin_cidr must be a valid CIDR and must not be open to the world."
  }
}
