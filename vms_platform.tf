variable "project_name" {
  type        = string
  default     = "netology"
  description = "Project prefix for VM names"
}

variable "vm_role_web" {
  type        = string
  default     = "platform-web"
  description = "Role suffix for web VM"
}

variable "vm_role_db" {
  type        = string
  default     = "platform-db"
  description = "Role suffix for db VM"
}


### vm_web vars

variable "vm_web_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "OS image family"
}

/*
variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "VM web name"
}
*/

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "VM web platform ID"
}
/* 
variable "vm_web_cores" {
  type        = number
  default     = 2
  description = "VM web CPU cores"
}
 
variable "vm_web_memory" {
  type        = number
  default     = 2
  description = "VM web RAM in GB"
}

variable "vm_web_core_fraction" {
  type        = number
  default     = 20
  description = "VM web vCPU core fraction"
}
*/
variable "vm_web_preemptible" {
  type        = bool
  default     = true
  description = "Is VM web preemptible"
}

variable "vm_web_nat" {
  type        = bool
  default     = false
  description = "Enable NAT for VM web"
}
/* 
variable "vm_web_serial_port_enable" {
  type        = number
  default     = 1
  description = "Enable serial port for VM web"
}
 */

### vm_db vars

variable "vm_db_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "VM db availability zone"
}

variable "vm_db_cidr" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "Subnet CIDR for zone ru-central1-b"
}

/* variable "vm_db_name" {
  type        = string
  default     = "netology-develop-platform-db"
  description = "VM db name"
} */

variable "vm_db_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "VM db platform ID"
}

/* 
variable "vm_db_cores" {
  type        = number
  default     = 2
  description = "VM db CPU cores"
} 


variable "vm_db_memory" {
  type        = number
  default     = 2
  description = "VM db RAM in GB"
}

variable "vm_db_core_fraction" {
  type        = number
  default     = 20
  description = "VM db vCPU core fraction"
}
*/
variable "vm_db_preemptible" {
  type        = bool
  default     = true
  description = "Is VM db preemptible"
}

variable "vm_db_nat" {
  type        = bool
  default     = false
  description = "Enable NAT for VM db"
}
/* 
variable "vm_db_serial_port_enable" {
  type        = number
  default     = 1
  description = "Enable serial port for VM db"
}
 */
variable "vms_resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    hdd_type      = string
  }))
  default = {
    web = {
      cores         = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 5
      hdd_type      = "network-hdd"
    }
    db = {
      cores         = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 5
      hdd_type      = "network-hdd"
    }
  }
  description = "Compute resources for web and db VMs"
}

variable "metadata" {
  type = map(object({
    serial-port-enable = number
    ssh-keys           = string
  }))
  default = {
    common = {
      serial-port-enable = 1
      ssh-keys           = "ubuntu:ssh-ed25519 ... оригинал не тут а в personal.auto.tfvars"
    }
  }
  description = "Common metadata for all VMs"
}
