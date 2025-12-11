@Regression @GetProjects
Feature: get projects

  Background:
    Given header Content-Type = application/json

    @GetProject200
  Scenario: get all projects
   And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getWorkspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api/
    And endpoint /v1/workspaces/{{workspaceId}}/projects
    When execute method GET
    Then the status code should be 200
    * print response
    * define projectId = $[0].id

  @GetProject400
  Scenario: get all projects Bad request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    Given call getWorkspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api/
    Given endpoint /v1/workspaces/{{workspaceId}}/projects/pepe
    When execute method GET
    Then the status code should be 400

  @GetProjetc401
  Scenario: get all projects Unauthorised
    Given call getWorkspaces.feature@GetWorkspaces200
    And header x-api-key = 32423423423fgdfgaefad
    And base url https://api.clockify.me/api/
    Given endpoint /v1/workspaces/{{workspaceId}}/projects
    When execute method GET
    Then the status code should be 401

  @GetProjetc404
  Scenario: get all projects Not found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    Given call getWorkspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api/
    Given endpoint /v1/workspaces/{{workspaceId}}/projectsPEPE
    When execute method GET
    Then the status code should be 404