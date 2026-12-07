variable "env" {
    type = string
    description = "Environment name, used in resource names"
}

variable "location" {
    type = string
    default = "eastus"  
}

variable "address_space" {
    type = list(string)
}

variable "subnet_prefix" {
    type = list(string)
}

variable "vm_size" {
    type = string
    default = "Standard_D2als_v6"
}

variable "tags" {
  type = map(string)
  default = {}
}