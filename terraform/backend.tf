terraform {
  backend "s3" {
    bucket = "nimbuscarts-terraform-state-720443382256"
    key    = "nimbuscarts/terraform.tfstate"
    region = "ap-southeast-2"
  }
}
