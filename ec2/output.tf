output "kohlsinfo" {
    value = {
       id_backend =  aws_instance.kohls["backend"].id
        public_ip_backend = aws_instance.kohls["backend"].public_ip
       id_frontend = aws_instance.kohls["frontend"].id
       public_ip_frontend = aws_instance.kohls["frontend"].public_ip
      id_db = aws_instance.kohls["db"].id
       public_ip_db =aws_instance.kohls["db"].public_ip
    }

}