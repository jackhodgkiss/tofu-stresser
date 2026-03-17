variable "name" {
  type = string
}

variable "flavor_name" {
  type = string
}

variable "image_id" {
  type = string
}

variable "network_id" {
  type = string
}

variable "key_pair" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "availability_zone" {
  type    = string
  default = "nova"
}

variable "user_data" {
  type    = string
  default = ""
}

variable "metadata" {
  type    = map(string)
  default = {}
}
