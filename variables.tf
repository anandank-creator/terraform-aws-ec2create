variable "instance_count" {
  default = 1
  type    = number
}
variable "ami" {
  default = "ami-00c110ece1fb90c0f"
  type    = string
}
variable "instance_type" {
  default = "t2.micro"
  type    = string
}
variable "key_name" {
  default = null
  type    = string
}
variable "root_block_device_size" {
  default = 8
  type    = number
}
variable "public_ip_needed" {
  default = true
  type    = bool
}
variable "security_group_ids" {
  default = null
  type    = list(string)
}
variable "tags" {
  type = map(string)
  default = {
    Name        = "demo-environment"
    Environment = "training"
    Client      = "devops-team"
  }
}
variable "name" {
  description = "Enter the value to be used for name arguments across resouces."
  default     = "demo-environment"
  type        = string
}
