@Regression @ProjectsId @tp8
Feature: Projects id Clockify

  Background:
    Given header Content-Type = application/json

  @FindProjectsById @probaresquema
  Scenario: Find project by ID
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getProjects.feature@GetProjects
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}
    When execute method GET
    Then the status code should be 200
    * print response
    And validar schema jsons/schemas/GETproyectoid.json

  @FindProjectId404
  Scenario: get project by id Not Found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getProjects.feature@GetProjects
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projectsssss/6819623c3e62a459a1c81a74
    When execute method GET
    Then the status code should be 404

  @FindProjectId400
  Scenario: get project by id Bad Request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getProjects.feature@GetProjects
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/1111111
    When execute method GET
    Then the status code should be 400

  @FindProjectId401
  Scenario: get project by id Unauthorised
    And header x-api-key = owM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getProjects.feature@GetProjects
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}
    When execute method GET
    Then the status code should be 401

