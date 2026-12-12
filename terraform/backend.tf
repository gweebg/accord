terraform {
  backend "s3" {
    bucket       = "accord-terraform-state-164892691163-eu-north-1-an"
    key          = "accord/terraform.tfstate"
    region       = "eu-north-1"
    profile      = "accord-tf-state"
    use_lockfile = true
    encrypt      = true
  }
}
