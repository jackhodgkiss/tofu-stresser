# ---------- Cloud / project ----------

variable "prefix" {
  description = "Name prefix for all created resources."
  type        = string
  default     = "tofu-stress"
}

# ---------- VM sizing ----------

variable "vm_count" {
  description = "Total number of VMs to create."
  type        = number
  default     = 10
}

variable "flavor_name" {
  description = "OpenStack flavor for the VMs."
  type        = string
  default     = "m1.small"
}

variable "image_name" {
  description = "Name of the Glance image to boot from."
  type        = string
  default     = "ubuntu-24.04"
}

# ---------- Networking ----------

variable "network_name" {
  description = "Name of the existing OpenStack network to attach VMs to."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH into VMs."
  type        = string
  default     = "0.0.0.0/0"
}

# ---------- SSH ----------

variable "ssh_public_key" {
  description = "SSH public key content to inject into VMs."
  type        = string
}

# ---------- Placement ----------

variable "availability_zones" {
  description = "List of availability zones to spread VMs across."
  type        = list(string)
  default     = ["nova"]
}

# ---------- Customisation ----------

variable "user_data" {
  description = "Cloud-init user data script (base64 or plain text)."
  type        = string
  default     = ""
}

variable "metadata" {
  description = "Extra metadata tags to attach to every VM."
  type        = map(string)
  default     = {}
}
