terraform {
  backend "s3" {
    bucket = "govindhan-arun7867"   # ✅ your new backend bucket
    key    = "state-test/terraform.tfstate"
    region = "us-east-1"
  }
}
