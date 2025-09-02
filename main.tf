terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "null" {}

resource "null_resource" "run_flask" {
  provisioner "local-exec" {
    command = "python app.py"
  }
}