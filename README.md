# Chikachow Infrastructure

Terraform configuration for Chikachow and related accounts.

- GitHub roots: [chikachow](github/chikachow) and [cysp](github/cysp).
- Cloudflare roots: [chikachow account](cloudflare/chikachow/account) and [chikachow.org zone](cloudflare/chikachow/zones/chikachow-org).
- Contentful roots: [organisation](contentful/chikachow/organization), [chikachow space](contentful/chikachow/spaces/chikachow), and its [master](contentful/chikachow/spaces/chikachow/environments/master) and [test](contentful/chikachow/spaces/chikachow/environments/test) environments.
- Shared [modules](modules) for GitHub repositories and rulesets.

[atlantis.yaml](atlantis.yaml) registers the Terraform roots for Atlantis.
The [TFLint workflow](.github/workflows/tflint.yml) lints each root and shared
module and publishes its findings to GitHub code scanning. The
[provider-schema ruleset](https://github.com/cysp/tflint-ruleset-provider-schema)
checks resource arguments for object keys Terraform would silently discard. The
[Contentful ruleset](https://github.com/cysp/tflint-ruleset-contentful) checks
Content Type field and Array item validations.

To lint an initialized Terraform root locally, run these commands from the
repository root with TFLint 0.66.0 and Terraform on your path:

```sh
tflint --init
tflint --chdir=contentful/chikachow/spaces/chikachow/environments/test --config="$PWD/.tflint.hcl"
```

The provider-schema rule runs `terraform providers schema -json` in the selected
directory. CI validates each deployment root as written, then selects a local
backend in its disposable checkout so schema inspection needs no state credentials.

## GitHub repository policies

Each repository's settings, rulesets, and environments are declared in its
`github_repository_*.tf` file within the relevant GitHub root.

Required status check contexts must match the check names reported by GitHub
Actions. Update the repository's ruleset configuration when renaming a required
check.

If required checks prevent a necessary repair and no bypass actors are configured,
a repository administrator can edit the rulesets. After recovery, restore the
intended rules and reconcile any manual changes with Terraform.

A deployment branch policy allowing `main` with no tag policies permits only
workflow runs on `main`. This policy matches the workflow run's `GITHUB_REF`, not
a commit checked out by a job. Commit selection and validation remain the
responsibility of the deployment workflows.

The chikachow-owned `cyspbot-releaser` GitHub App is shared release automation.
`github/cysp/locals.tf` records its App ID; each repository uses
`github-repository-ruleset-protect-release-tags` to grant creation bypass while
keeping updates and deletion forbidden. The module applies the same tag
patterns and enforcement to both rulesets; bypass actors apply only to creation.
App registration, key provisioning, and installation are managed outside this
root. The provider's [installation resource](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/app_installation_repository)
does not support the GitHub App authentication used by Atlantis. The
[token broker deployment](https://github.com/chikachow/github-app-token-broker-deploy)
owns the release App's key binding and repository-specific token issuance policy.
