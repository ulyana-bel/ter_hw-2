locals {
  vm_web_name = "${var.project_name}-${var.vpc_name}-${var.vm_role_web}"
  vm_db_name  = "${var.project_name}-${var.vpc_name}-${var.vm_role_db}"
}
