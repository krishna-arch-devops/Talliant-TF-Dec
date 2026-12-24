locals {
  platform_versions = jsondecode(file("${path.module}/../../../platform-versions.json"))
}
