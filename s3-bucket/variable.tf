variable "region" {
  default = "us-east-1"
}

variable "bucket_names" {
  type    = list(string)
  default = ["govi-bucket-1-2021222", "govi-bucket-2-2025122", "govi-bucket-3-2025122"]
}
