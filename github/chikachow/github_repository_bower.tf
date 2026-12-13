import {
  to = module.bower_repository.github_repository.this
  id = "bower"
}

import {
  to = module.bower_repository.github_branch_default.this[0]
  id = "bower"
}

module "bower_repository" {
  source = "../../modules/github-repository"

  name        = "bower"
  description = "Personal assistant built with Pi on Cloudflare Workers"
  visibility  = "private"

  has_issues   = true
  has_projects = true
  has_wiki     = true

  allow_merge_commit     = true
  allow_squash_merge     = true
  allow_auto_merge       = false
  allow_update_branch    = false
  delete_branch_on_merge = false

  dependabot_security_updates_enabled = null
  vulnerability_alerts_enabled        = null
}
