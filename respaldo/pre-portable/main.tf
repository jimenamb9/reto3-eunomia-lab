terraform {
  required_providers {
    null = { source = "hashicorp/null", version = "~> 3.2" }
  }
}
variable "lab" { default = "/home/vscode/lab" }
resource "null_resource" "laboratorio" {
  triggers = {
    agentes = filemd5("${var.lab}/agentes.txt")
    script  = filemd5("${var.lab}/up.sh")
  }
  provisioner "local-exec" { command = "${var.lab}/up.sh" }
}
