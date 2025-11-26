variable "ami_id" {
    type = string
    description = "the AMI is used fot creating EC2 instance"
}

variable "instance_type" {
    type = string
    description = "the instance type is used for creating EC2 instance"
    validation {
        condition    = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
        error_message = "please select either t3.micro or t3.small or t3.medium"
    }
}

variable "sg_ids" {
    type = list
}

variable "tags" {
    type = map
    default = {

    }
}