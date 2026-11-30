terraform {
  required_version = ">= 1.12, < 2.0"

  required_providers {
    contentful = {
      source  = "cysp/contentful"
      version = "~> 0.3.1"
    }
  }
}
