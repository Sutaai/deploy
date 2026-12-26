variable "home_ip" {
  type        = set(string)
  sensitive   = true
  description = "Home's IP"
}

locals {
  all_ips = toset(["0.0.0.0/0", "::/0"])
}
