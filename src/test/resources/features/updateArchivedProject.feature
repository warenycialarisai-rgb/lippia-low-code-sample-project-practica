@Regression @updateProject
Feature: update project Clockify

  Background:
    Given header Content-Type = application/json

  @UpdateArchived @soloeste
  Scenario: update arcyhived project
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call addProject.feature@AddProject201
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/{{projectId}}
    And set value "true" of key archived in body jsons/bodies/bdy_updateProject.json
    When execute method PUT
    Then the status code should be 200
    And validate response should be archived = "true"
    * print response


  @UpdateProject400
  Scenario: Update Project Bad Request
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getWorkspaces.feature@GetWorkspaces
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/lololo
    And set value "true" of key archived in body jsons/bodies/bdy_updateProject.json
    When execute method PUT
    Then the status code should be 400

  @UpdateProject401
  Scenario: Update Project Unauthorised
    And header x-api-key = jhsdjwsfweuirhti3w4
    And call getWorkspaces.feature@GetWorkspaces
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects/6535738fc64c131fb4e8f984
    And set value "true" of key archived in body jsons/bodies/bdy_updateProject.json
    When execute method PUT
    Then the status code should be 401

  @UpdateProject404
  Scenario: Update Project Not Found
    And header x-api-key = OWM2N2JkNDMtZjI1YS00MjljLTkzYzMtOGY4M2E0NmRhMGUw
    And call getWorkspaces.feature@GetWorkspaces
    And base url https://api.clockify.me/api
    And endpoint /v1/workspaces/{{workspaceId}}/projects1234/jhsdjwsfweuirhti3w4
    And set value "true" of key archived in body jsons/bodies/bdy_updateProject.json
    When execute method PUT
    Then the status code should be 404