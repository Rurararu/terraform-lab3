terraform {
  backend "s3" {
    bucket       = "tf-state-lab3-drebot-solomia-06"
    key          = "env/dev/var-06.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}