@Regression @Workspace
Feature: get workspaces

  Background:
    Given header Content-Type = application/json

  @GetWorkspaces200
  Scenario: get all my workspaces
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    Given base url https://api.clockify.me/api/
    And endpoint v1/workspaces
    When execute method GET
    Then the status code should be 200
    * define workspaceId = $.[0].id
