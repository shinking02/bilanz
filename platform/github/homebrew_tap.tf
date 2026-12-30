resource "github_repository" "homebrew_tap" {
  name        = "homebrew-tap"
  description = "Homebrew tap"
  visibility  = "public"

  has_issues   = false
  has_projects = false
  has_wiki     = false

  auto_init = true
}
