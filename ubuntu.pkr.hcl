
packer {
  required_plugins {
    vagrant = {
      version = "~> 1"
      source  = "github.com/hashicorp/vagrant"
    }
  }
}

source "vagrant" "ubuntu" {
  source_path  = "ubuntu/jammy64"
  provider     = "virtualbox"
  communicator = "ssh"
  output_dir   = "output-ubuntu"
}

build {
  sources = ["source.vagrant.ubuntu"]

  provisioner "shell" {
    script = "scripts/instalar.sh"
  }
}
