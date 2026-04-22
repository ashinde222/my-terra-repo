terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.41.0"
    }
  }
}

provider "aws" {
 

		access_key = var.acck
		secret_key = var.seck
		region	= "ap-south-1"
}
