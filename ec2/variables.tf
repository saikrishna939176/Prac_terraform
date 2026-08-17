variable "instance_name" {
    type=list
    default = ["db" ,"backend" ,"frontend"]
}

variable "tags" {
    type =map
    default = {
        project = "Kohls"
        Createdby = "krishna"
        createddate = "24 july 2025"
    }
}

variable "ingress_port" {
    type = number
    default = 22
}

variable "outgress_port" {
    default = 0
}

variable "description" {
    default = "Allow SSH"
}

variable "ci_cdr" {
    default = ["0.0.0.0/0"]
}

variable "ingress_protocol" {
    default = "tcp"
}
