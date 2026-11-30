terraform {
  required_providers {
    null = { source = "hashicorp/null", version = "~> 3.2" }
  }
}
locals { lab = abspath("${path.module}/..") }
resource "null_resource" "laboratorio" {
  triggers = {
    agentes = filemd5("${local.lab}/agentes.txt")
    script  = filemd5("${local.lab}/up.sh")
  }
  provisioner "local-exec" { command = "${local.lab}/up.sh" }
}
