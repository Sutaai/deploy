import {
  to = hcloud_firewall.http
  id = "1979594"
}

import {
  to = hcloud_firewall.ssh
  id = "10432700"
}

import {
  to = hcloud_firewall.syncthing
  id = "10432708"
}

resource "hcloud_firewall" "http" {
  name = "fw-http"

  apply_to {
    label_selector = "HTTP"
  }

  rule {
    description = "Allow HTTP worldwide"
    direction   = "in"
    port        = "80"
    protocol    = "tcp"
    source_ips  = local.all_ips
  }
  rule {
    description = "Allow HTTPS worldwide"
    direction   = "in"
    port        = "443"
    protocol    = "tcp"
    source_ips  = local.all_ips
  }
}

resource "hcloud_firewall" "ssh" {
  name = "fw-ssh-custom"
  apply_to {
    label_selector = "SSH=custom"
  }
  rule {
    description = "Allow SSH connections from home"
    direction   = "in"
    port        = "2395"
    protocol    = "tcp"
    source_ips  = var.home_ip
  }
}

resource "hcloud_firewall" "syncthing" {
  name = "fw-syncthing"

  apply_to {
    label_selector = "Syncthing"
  }

  rule {
    description = "Syncthing - TCP"
    direction   = "in"
    port        = "22000"
    protocol    = "tcp"
    source_ips  = local.all_ips
  }
  rule {
    description = "Syncthing - UDP"
    direction   = "in"
    port        = "22000"
    protocol    = "udp"
    source_ips  = local.all_ips
  }
}
