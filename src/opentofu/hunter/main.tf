terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.72.0"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.29.0"
    }
  }

  # A future Ragers implementation
  # encryption {
  #   method "external" "ragers" {
  #     encrypt_command = ["ragers", "integration", "opentofu", "encrypt"]
  #     decrypt_command = ["ragers", "integration", "opentofu", "decrypt"]
  #   }

  #   state {
  #     method = method.external.ragers
  #   }

  #   plan {
  #     method = method.external.ragers
  #   }
  # }
}

import {
  to = hcloud_server.hunter
  id = "Hunter"
}

resource "hcloud_server" "hunter" {
  backups           = false
  delete_protection = true
  image             = "ubuntu-24.04"
  keep_disk         = true
  labels = {
    HTTP      = ""
    Komodo    = "v1"
    SSH       = "custom"
    Syncthing = ""
  }
  location                 = "hel1"
  name                     = "Hunter"
  placement_group_id       = 0
  rebuild_protection       = true
  shutdown_before_deletion = true
  server_type              = "cx33"
  # rescue                   = "linux64"
}
