# Plan-only tests against a mocked Vercel provider: no credentials, no API calls,
# nothing created. Run with `tofu test` from modules/vercel.

mock_provider "vercel" {}

variables {
  name    = "example-app"
  team_id = "team_example"
}

run "reports_deployments_to_github" {
  command = plan

  variables {
    git_repository = { type = "github", repo = "example-org/example-app" }
  }

  assert {
    condition     = vercel_project.this.git_provider_options.create_deployments == true
    error_message = "a project connected to a repo must be created with GitHub deployments on"
  }
}

run "plans_without_a_repo" {
  command = plan

  assert {
    condition     = vercel_project.this.git_repository == null
    error_message = "a project without a repo must still plan"
  }
}
