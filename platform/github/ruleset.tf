locals {
  # Accepting checks only from GitHub Actions keeps other apps from satisfying them.
  github_actions_app_id = 15368
}

resource "github_repository_ruleset" "bilanz_default_branch" {
  name        = "default-branch"
  repository  = github_repository.bilanz.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true

    pull_request {}

    required_status_checks {
      required_check {
        context        = "Result"
        integration_id = local.github_actions_app_id
      }
    }
  }
}
