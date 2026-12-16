variable "ssh_cidr" {
  description = "IPv4 CIDR allowed to SSH through the EC2 security group."
  type        = string

  validation {
    condition     = try(cidrnetmask(var.ssh_cidr) != "0.0.0.0", false)
    error_message = "ssh_cidr must be a valid IPv4 CIDR narrower than /0."
  }
}

variable "ami_id" {
  description = "Ubuntu x86_64 AMI ID in us-east-1."
  type        = string
  default     = "ami-0e86e20dae9224db8"
}

variable "instance_type" {
  description = "EC2 instance type used to build and run the app."
  type        = string
  default     = "t3.micro"
}
