@Regression @addProject
Feature: Add project Clockify

  Background:
   Given header Content-Type = application/json
    And generar nombre random para proyecto


@AddProject201
 Scenario: add project
   And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
   And call getWorkspaces.feature@GetWorkspaces200
   And base url https://api.clockify.me/api
   And endpoint /v1/workspaces/{{workspaceId}}/projects
   And set value {{nombreProyecto}} of key name in body jsons/bodies/bdy_AddProject.json
   When ejecutar metodo POST
   Then the status code should be 201
  * print response
  * define projectId = $.id
   And response should be $.name = {{nombreProyecto}}

  @AddProject400
  Scenario: add project Bad Request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getWorkspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects
    And set value " " of key tasks[0].name in body jsons/bodies/bdy_AddProject.json
    When execute method POST
    Then the status code should be 400

  @AddProject401
  Scenario: add project Unauthorized
    And header x-api-key = pepepepepeepepepepepepepepepeppepepepe
    And call getWorkspaces.feature@GetWorkspaces200
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects
    And set value {{nombreProyecto}} of key name in body jsons/bodies/bdy_AddProject.json
    When execute method POST
    Then the status code should be 401

  @AddProject404
  Scenario: add project Not Found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    Given call getWorkspaces.feature@GetWorkspaces200
    Given base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/4356465
    And set value {{nombreProyecto}} of key name in body jsons/bodies/bdy_AddProject.json
    When execute method POST
    Then the status code should be 404