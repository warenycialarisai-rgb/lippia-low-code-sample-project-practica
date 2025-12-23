@Regression @Projects
Feature: get projects

  Background:
    Given header Content-Type = application/json
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw

  @GetProject200 @Smoke
  Scenario: get all projects
    And call Workspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api/
    And endpoint /v1/workspaces/{{workspaceId}}/projects?name=Proyecto%20TP%20FINAL
    When execute method GET
    Then the status code should be 200
    * define projectId = $.[0].id



