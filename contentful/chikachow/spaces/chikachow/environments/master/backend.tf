terraform {
  backend "s3" {
    bucket       = "chikachow-tfstate"
    key          = "contentful/chikachow/spaces/chikachow/environments/master/terraform.tfstate"
    use_lockfile = true

    region = "auto"
    endpoints = {
      s3 = "https://t3.storage.dev"
    }
    use_path_style = true

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}
