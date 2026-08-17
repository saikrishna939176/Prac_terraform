data "aws_ami" "kohls" {
    owners = ["137112412989"]

    filter {
        name = "name"
        values = ["al2023-ami-2023.12.20260803.3-kernel-6.18-x86_64"]
    }

}