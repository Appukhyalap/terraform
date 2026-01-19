/* variable "ec2_ubuntu_ami" {
default = "ami-0ecb62995f68bb549"  
}  */




variable "ec2_ubuntu_ami" {
  description = "Ubuntu AMI ID for us-east-1"
  type        = string
  default     = "ami-0ecb62995f68bb549"
}
